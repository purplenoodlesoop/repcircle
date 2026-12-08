import "dart:convert";

import "package:caffeine/caffeine.dart";
import "package:drift/native.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:repcircle/app/backoff.dart";
import "package:repcircle/app/browser.dart";
import "package:repcircle/app/rpc.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/enrol/model/enrol_status.dart";
import "package:repcircle/enrol/model/enrolment.dart";
import "package:repcircle/enrol/store/enrol.dart";
import "package:repcircle/enrol/store/invitation.dart";
import "package:repcircle/gen/repcircle/v1/group.pb.dart";
import "package:repcircle/storage/database.dart";

final class LossyApi implements CircleApi {
  LossyApi({required this.lost, this.group});

  final String? group;

  final int lost;

  final tokens = <String>[];

  final invites = <String>[];

  Membership _answer(String token) {
    tokens.add(token);
    if (tokens.length <= lost) {
      throw const GrpcError.unavailable("response lost");
    }
    return Membership(
      groupId: group ?? "group-$token",
      memberId: "member-$token",
      invite: Invite(code: "invite"),
    );
  }

  @override
  Future<Membership> create(CreateGroupRequest request) async =>
      _answer(request.token);

  @override
  Future<Membership> join(JoinGroupRequest request) async {
    invites.add(request.invite);
    return _answer(request.token);
  }

  @override
  Future<Invite> rotate(String token) async => Invite(code: "rotated");
}

final class FlakyDatabase extends LocalDatabase {
  FlakyDatabase() : super(NativeDatabase.memory());

  final failures = <String>[];

  @override
  Future<int> putCircle({
    required String groupId,
    required String memberId,
    required String token,
    required String invite,
    required String name,
    required String nickname,
    required bool creator,
  }) {
    if (failures.isEmpty) {
      failures.add(token);
      throw StateError("storage full");
    }
    return super.putCircle(
      groupId: groupId,
      memberId: memberId,
      token: token,
      invite: invite,
      name: name,
      nickname: nickname,
      creator: creator,
    );
  }
}

final class FixedBrowser implements Browser {
  const FixedBrowser(this.fragment);

  @override
  final String fragment;

  @override
  String get timezone => "UTC";

  @override
  void reload() {}
}

final class Harness {
  Harness({required LocalDatabase db, required this.api, String fragment = ""})
    : scope = Scope(
        overrides: {
          browser.overrideWith(Store.accum((_) => FixedBrowser(fragment))),
          database.overrideWith(Store.accum((_) => db)),
          circleApi.overrideWith(Store.derive((_) => api)),
          backoff.overrideWith(
            Store.accum(
              (_) => const Backoff(steps: IListConst([Duration.zero])),
            ),
          ),
        },
      );

  final LossyApi api;

  final Scope scope;

  Future<EnrolStatus> settled() => scope
      .stream(enrolStatus)
      .firstWhere((s) => s is Enrolled || s is EnrolFailed);
}

void main() {
  late LocalDatabase db;

  setUp(() => db = LocalDatabase(NativeDatabase.memory()));

  tearDown(() => db.close());

  test("a lost create response is retried with the same token", () async {
    final harness = Harness(db: db, api: LossyApi(lost: 2));
    harness.scope.read(enrolStatus);
    await harness.scope.fire(
      enrolRequested,
      const EnrolRequest.create(name: "Gym", nickname: "Ann", timezone: "UTC"),
    );
    final tokens = harness.api.tokens;
    expect(tokens, hasLength(3));
    expect(tokens.toSet(), hasLength(1));
    expect(base64Url.decode(base64Url.normalize(tokens.first)), hasLength(32));
    expect(harness.scope.read(enrolStatus), isA<Enrolled>());
    final kept = await db.allCircles().get();
    expect(kept.single.token, tokens.first);
    expect(kept.single.creator, isTrue);
    expect(await db.pendingEnrolments().get(), isEmpty);
    harness.scope.dispose();
  });

  test("an enrolment left pending is resumed with its token", () async {
    await const Enrolment.join(
      token: "kept-token",
      invite: "code",
      nickname: "Bo",
    ).keepIn(db);
    final harness = Harness(db: db, api: LossyApi(lost: 1));
    final status = harness.settled();
    harness.scope.read(enrolStatus);
    expect(await status, isA<Enrolled>());
    expect(harness.api.tokens, ["kept-token", "kept-token"]);
    final kept = await db.allCircles().get();
    expect(kept.single.token, "kept-token");
    expect(kept.single.creator, isFalse);
    expect(await db.pendingEnrolments().get(), isEmpty);
    harness.scope.dispose();
  });

  test("a new join is sent even with an older enrolment kept", () async {
    await const Enrolment.create(
      token: "old-token",
      name: "Gym",
      nickname: "Ann",
      timezone: "UTC",
    ).keepIn(db);
    final harness = Harness(
      db: db,
      api: LossyApi(lost: 0),
      fragment: "#join=other",
    );
    expect(harness.scope.read(invitation)?.code, "other");
    final resumed = harness.settled();
    harness.scope.read(enrolStatus);
    expect(await resumed, isA<Enrolled>());
    expect(harness.scope.read(invitation)?.code, "other");
    await harness.scope.fire(
      enrolRequested,
      const EnrolRequest.join(invite: "other", nickname: "Bo"),
    );
    expect(harness.api.invites, ["other"]);
    expect(harness.api.tokens, hasLength(2));
    expect(harness.api.tokens.last, isNot("old-token"));
    expect(harness.scope.read(invitation), isNull);
    expect(await db.allCircles().get(), hasLength(2));
    expect(await db.pendingEnrolments().get(), isEmpty);
    harness.scope.dispose();
  });

  test(
    "a held circle keeps its membership when its invite is opened",
    () async {
      await db.putCircle(
        groupId: "g1",
        memberId: "m1",
        token: "t1",
        invite: "inv1",
        name: "C",
        nickname: "Al",
        creator: true,
      );
      final api = LossyApi(lost: 0, group: "g1");
      final harness = Harness(db: db, api: api, fragment: "#join=inv1");
      harness.scope.read(enrolStatus);
      await harness.scope.fire(
        enrolRequested,
        const EnrolRequest.join(invite: "inv1", nickname: "Al"),
      );
      await harness.scope.fire(
        enrolRequested,
        const EnrolRequest.join(invite: "inv2", nickname: "Al"),
      );
      expect(api.invites, ["inv2"]);
      final kept = await db.allCircles().get();
      expect(kept.single.token, "t1");
      expect(kept.single.creator, isTrue);
      expect(await db.pendingEnrolments().get(), isEmpty);
      harness.scope.dispose();
    },
  );

  test("opening a held circle's invite shows that circle", () async {
    for (final group in ["g1", "g2"]) {
      await db.putCircle(
        groupId: group,
        memberId: "m-$group",
        token: "t-$group",
        invite: "inv-$group",
        name: group,
        nickname: "Al",
        creator: false,
      );
    }
    final harness = Harness(
      db: db,
      api: LossyApi(lost: 0),
      fragment: "#join=inv-g2",
    );
    final shown = await harness.scope
        .stream(currentCircle)
        .firstWhere((c) => c != null);
    expect(shown?.groupId, "g2");
    expect(harness.scope.read(openInvitation), isNull);
    expect(harness.api.tokens, isEmpty);
    await Future<void>.delayed(Duration.zero);
    harness.scope.dispose();
  });

  test("a membership the browser failed to save is kept to resume", () async {
    final flaky = FlakyDatabase();
    final first = Harness(db: flaky, api: LossyApi(lost: 0));
    first.scope.read(enrolStatus);
    await first.scope.fire(
      enrolRequested,
      const EnrolRequest.create(name: "Gym", nickname: "Ann", timezone: "UTC"),
    );
    expect(first.scope.read(enrolStatus), isA<EnrolFailed>());
    final pending = await flaky.pendingEnrolments().get();
    expect(pending.single.token, flaky.failures.single);
    first.scope.dispose();
    final api = LossyApi(lost: 0);
    final second = Harness(db: flaky, api: api);
    final resumed = second.settled();
    second.scope.read(enrolStatus);
    expect(await resumed, isA<Enrolled>());
    expect(api.tokens, [flaky.failures.single]);
    expect((await flaky.allCircles().get()).single.token, api.tokens.single);
    second.scope.dispose();
    await flaky.close();
  });
}

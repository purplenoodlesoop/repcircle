import "dart:convert";

import "package:caffeine/caffeine.dart";
import "package:drift/native.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:repcircle/app/backoff.dart";
import "package:repcircle/app/browser.dart";
import "package:repcircle/app/rpc.dart";
import "package:repcircle/circle/store/circles.dart";
import "package:repcircle/enrol/model/enrol_status.dart";
import "package:repcircle/enrol/model/enrolment.dart";
import "package:repcircle/enrol/model/invite_link.dart";
import "package:repcircle/enrol/model/invite_resolution.dart";
import "package:repcircle/enrol/store/enrol.dart";
import "package:repcircle/enrol/store/invitation.dart";
import "package:repcircle/enrol/widget/join_form.dart";
import "package:repcircle/gen/repcircle/v1/group.pb.dart";
import "package:repcircle/storage/database.dart";

final class LossyApi implements CircleApi {
  LossyApi({
    required this.lost,
    this.group,
    this.groups = const IMapConst({}),
    this.resolveLost = 0,
  });

  final String? group;

  final int lost;

  final IMap<String, String> groups;

  final int resolveLost;

  final tokens = <String>[];

  final invites = <String>[];

  final resolved = <String>[];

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

  @override
  Future<String> resolve(String invite) async {
    resolved.add(invite);
    if (resolved.length <= resolveLost) {
      throw const GrpcError.unavailable("response lost");
    }
    final group = groups[invite];
    if (group == null) {
      throw const GrpcError.notFound("this invite is not known");
    }
    return group;
  }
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

  Future<T> until<T>(Store<T> store, bool Function(T) done) {
    final now = scope.read(store);
    return done(now) ? Future.value(now) : scope.stream(store).firstWhere(done);
  }

  Future<InviteResolution> resolution() => until(
    inviteResolution,
    (r) =>
        r is InviteHeld ||
        r is InviteJoinable ||
        r is InviteUnknown ||
        r is InviteFailed,
  );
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
    expect(await harness.resolution(), const InviteResolution.held("g2"));
    expect(harness.api.resolved, isEmpty);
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

  for (final creator in [false, true]) {
    test("opening a newer invite of a held circle selects it without joining "
        "(creator: $creator)", () async {
      for (final group in ["g1", "g2"]) {
        await db.putCircle(
          groupId: group,
          memberId: "m-$group",
          token: "t-$group",
          invite: "old-$group",
          name: group,
          nickname: "Al",
          creator: creator,
        );
      }
      final api = LossyApi(lost: 0, groups: const IMapConst({"new-g2": "g2"}));
      final harness = Harness(db: db, api: api, fragment: "#join=new-g2");
      harness.scope.read(enrolStatus);
      expect(await harness.resolution(), const InviteResolution.held("g2"));
      await harness.until(
        circles,
        (c) => c.known.any((circle) => circle.invite == "new-g2"),
      );
      expect(harness.scope.read(currentCircle)?.groupId, "g2");
      expect(harness.scope.read(openInvitation), isNull);
      expect(api.resolved, ["new-g2"]);
      expect(api.invites, isEmpty);
      expect(api.tokens, isEmpty);
      final row = await db.circleOf(groupId: "g2").getSingle();
      expect(row.invite, "new-g2");
      expect(row.token, "t-g2");
      expect(row.memberId, "m-g2");
      expect(row.creator, creator);
      expect(await db.allCircles().get(), hasLength(2));
      expect(await db.pendingEnrolments().get(), isEmpty);
      harness.scope.dispose();
    });
  }

  test("an invite of a circle not held shows the join form", () async {
    await db.putCircle(
      groupId: "g1",
      memberId: "m1",
      token: "t1",
      invite: "inv1",
      name: "C",
      nickname: "Al",
      creator: false,
    );
    final api = LossyApi(
      lost: 0,
      group: "g2",
      groups: const IMapConst({"inv2": "g2"}),
    );
    final harness = Harness(db: db, api: api, fragment: "#join=inv2");
    harness.scope.read(enrolStatus);
    expect(await harness.resolution(), const InviteResolution.joinable("inv2"));
    expect(
      (await harness.until(openInvitation, (i) => i != null))?.code,
      "inv2",
    );
    await harness.scope.fire(
      enrolRequested,
      const EnrolRequest.join(invite: "inv2", nickname: "Bo"),
    );
    expect(api.invites, ["inv2"]);
    expect(harness.scope.read(enrolStatus), const EnrolStatus.enrolled("g2"));
    expect(await db.allCircles().get(), hasLength(2));
    harness.scope.dispose();
  });

  testWidgets("an unknown invite is reported before a nickname is asked", (
    tester,
  ) async {
    final api = LossyApi(lost: 0);
    final harness = Harness(db: db, api: api, fragment: "#join=gone");
    final resolved = await tester.runAsync(() {
      harness.scope.read(enrolStatus);
      return harness.resolution();
    });
    expect(resolved, const InviteResolution.unknown("gone"));
    await tester.pumpWidget(
      Caffeine(
        scopeFactory: (_) => harness.scope,
        child: const MaterialApp(
          home: Scaffold(
            body: InvitePanel(invite: InviteLink(code: "gone")),
          ),
        ),
      ),
    );
    expect(find.textContaining("This invite is no longer valid"), findsOne);
    expect(find.byType(TextField), findsNothing);
    expect(find.byType(JoinForm), findsNothing);
    expect(api.invites, isEmpty);
    expect(api.tokens, isEmpty);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(() async => harness.scope.dispose());
  });

  test("a resolve lost in transport is retried", () async {
    final api = LossyApi(
      lost: 0,
      groups: const IMapConst({"inv": "g9"}),
      resolveLost: 2,
    );
    final harness = Harness(db: db, api: api, fragment: "#join=inv");
    final seen = <InviteResolution>[harness.scope.read(inviteResolution)];
    final watching = harness.scope.stream(inviteResolution).listen(seen.add);
    expect(await harness.resolution(), const InviteResolution.joinable("inv"));
    expect(api.resolved, ["inv", "inv", "inv"]);
    expect(seen.whereType<InviteRetrying>(), hasLength(2));
    expect(seen.whereType<InviteJoinable>(), hasLength(1));
    expect(seen.last, const InviteResolution.joinable("inv"));
    expect(api.invites, isEmpty);
    await watching.cancel();
    harness.scope.dispose();
  });
}

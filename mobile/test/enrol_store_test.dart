import "dart:convert";

import "package:caffeine/caffeine.dart";
import "package:drift/native.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:repcircle/app/backoff.dart";
import "package:repcircle/app/rpc.dart";
import "package:repcircle/enrol/model/enrol_status.dart";
import "package:repcircle/enrol/model/enrolment.dart";
import "package:repcircle/enrol/store/enrol.dart";
import "package:repcircle/gen/repcircle/v1/group.pb.dart";
import "package:repcircle/storage/database.dart";

final class LossyApi implements CircleApi {
  LossyApi({required this.lost});

  final int lost;

  final tokens = <String>[];

  Membership _answer(String token) {
    tokens.add(token);
    if (tokens.length <= lost) {
      throw const GrpcError.unavailable("response lost");
    }
    return Membership(
      groupId: "group-${tokens.first}",
      memberId: "member-${tokens.first}",
      invite: Invite(code: "invite"),
    );
  }

  @override
  Future<Membership> create(CreateGroupRequest request) async =>
      _answer(request.token);

  @override
  Future<Membership> join(JoinGroupRequest request) async =>
      _answer(request.token);

  @override
  Future<Invite> rotate(String token) async => Invite(code: "rotated");
}

final class Harness {
  Harness({required LocalDatabase db, required this.api})
    : scope = Scope(
        overrides: {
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
    expect(await db.pendingEnrolment().get(), isEmpty);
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
    expect(await db.pendingEnrolment().get(), isEmpty);
    harness.scope.dispose();
  });
}

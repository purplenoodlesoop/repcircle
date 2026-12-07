import "dart:convert";
import "dart:math";

import "package:freezed_annotation/freezed_annotation.dart";
import "package:repcircle/app/rpc.dart";
import "package:repcircle/circle/model/circle.dart";
import "package:repcircle/gen/repcircle/v1/group.pb.dart";
import "package:repcircle/storage/database.dart";

part "enrolment.freezed.dart";

@freezed
sealed class Enrolment with _$Enrolment {
  const factory Enrolment.create({
    required String token,
    required String name,
    required String nickname,
    required String timezone,
  }) = CreateEnrolment;

  const factory Enrolment.join({
    required String token,
    required String invite,
    required String nickname,
  }) = JoinEnrolment;

  const Enrolment._();

  factory Enrolment.fromRow(EnrolmentRow row) => switch (row.invite) {
    final String invite => Enrolment.join(
      token: row.token,
      invite: invite,
      nickname: row.nickname,
    ),
    null => Enrolment.create(
      token: row.token,
      name: row.name,
      nickname: row.nickname,
      timezone: row.timezone,
    ),
  };

  static String mint(Random random) => base64Url
      .encode(List<int>.generate(32, (_) => random.nextInt(256)))
      .replaceAll("=", "");

  Future<int> keepIn(LocalDatabase db) => switch (this) {
    CreateEnrolment(
      :final token,
      :final name,
      :final nickname,
      :final timezone,
    ) =>
      db.putEnrolment(
        token: token,
        invite: null,
        name: name,
        nickname: nickname,
        timezone: timezone,
      ),
    JoinEnrolment(:final token, :final invite, :final nickname) =>
      db.putEnrolment(
        token: token,
        invite: invite,
        name: "",
        nickname: nickname,
        timezone: "",
      ),
  };

  Future<Membership> sendTo(CircleApi api) => switch (this) {
    CreateEnrolment(
      :final token,
      :final name,
      :final nickname,
      :final timezone,
    ) =>
      api.create(
        CreateGroupRequest(
          name: name,
          nickname: nickname,
          timezone: timezone,
          token: token,
        ),
      ),
    JoinEnrolment(:final token, :final invite, :final nickname) => api.join(
      JoinGroupRequest(invite: invite, nickname: nickname, token: token),
    ),
  };

  Circle enrolledAs(Membership membership) => Circle(
    groupId: membership.groupId,
    memberId: membership.memberId,
    token: token,
    invite: membership.invite.code,
    name: switch (this) {
      CreateEnrolment(:final name) => name,
      JoinEnrolment() => "",
    },
    nickname: nickname,
    creator: this is CreateEnrolment,
  );
}

@freezed
sealed class EnrolRequest with _$EnrolRequest {
  const factory EnrolRequest.resume() = ResumeEnrol;

  const factory EnrolRequest.create({
    required String name,
    required String nickname,
    required String timezone,
  }) = CreateEnrol;

  const factory EnrolRequest.join({
    required String invite,
    required String nickname,
  }) = JoinEnrol;

  const EnrolRequest._();

  Enrolment? withToken(String token) => switch (this) {
    ResumeEnrol() => null,
    CreateEnrol(:final name, :final nickname, :final timezone) =>
      Enrolment.create(
        token: token,
        name: name,
        nickname: nickname,
        timezone: timezone,
      ),
    JoinEnrol(:final invite, :final nickname) => Enrolment.join(
      token: token,
      invite: invite,
      nickname: nickname,
    ),
  };
}

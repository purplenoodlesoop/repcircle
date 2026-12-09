import "package:freezed_annotation/freezed_annotation.dart";
import "package:repcircle/app/failure.dart";

part "invite_resolution.freezed.dart";

@freezed
sealed class InviteResolution with _$InviteResolution {
  const factory InviteResolution.none() = InviteNone;

  const factory InviteResolution.checking(String code) = InviteChecking;

  const factory InviteResolution.retrying(String code, Failure failure) =
      InviteRetrying;

  const factory InviteResolution.joinable(String code) = InviteJoinable;

  const factory InviteResolution.held(String groupId) = InviteHeld;

  const factory InviteResolution.unknown(String code) = InviteUnknown;

  const factory InviteResolution.failed(String code, Failure failure) =
      InviteFailed;
}

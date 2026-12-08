import "package:freezed_annotation/freezed_annotation.dart";
import "package:repcircle/app/failure.dart";

part "enrol_status.freezed.dart";

@freezed
sealed class EnrolStatus with _$EnrolStatus {
  const factory EnrolStatus.idle() = EnrolIdle;

  const factory EnrolStatus.sending() = EnrolSending;

  const factory EnrolStatus.retrying(Failure failure) = EnrolRetrying;

  const factory EnrolStatus.failed(Failure failure) = EnrolFailed;

  const factory EnrolStatus.enrolled(String groupId) = Enrolled;
}

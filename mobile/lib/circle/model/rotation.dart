import "package:freezed_annotation/freezed_annotation.dart";
import "package:repcircle/app/failure.dart";

part "rotation.freezed.dart";

@freezed
sealed class Rotation with _$Rotation {
  const factory Rotation.idle() = RotationIdle;

  const factory Rotation.rotating() = Rotating;

  const factory Rotation.retrying(Failure failure) = RotationRetrying;

  const factory Rotation.failed(Failure failure) = RotationFailed;
}

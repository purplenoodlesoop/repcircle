import "package:freezed_annotation/freezed_annotation.dart";
import "package:grpc/grpc.dart";

part "failure.freezed.dart";

@freezed
sealed class Failure with _$Failure {
  const factory Failure.transport({
    required String code,
    required String detail,
  }) = TransportFailure;

  const factory Failure.outdated() = OutdatedFailure;

  const factory Failure.refused({
    required int code,
    required String codeName,
    required String detail,
  }) = RefusedFailure;

  const factory Failure.local(String detail) = LocalFailure;

  const Failure._();

  factory Failure.of(Object error) => switch (error) {
    GrpcError(
      code: StatusCode.unavailable ||
          StatusCode.unknown ||
          StatusCode.deadlineExceeded,
    ) =>
      Failure.transport(code: error.codeName, detail: error.message ?? ""),
    GrpcError(code: StatusCode.failedPrecondition) => const Failure.outdated(),
    GrpcError() => Failure.refused(
      code: error.code,
      codeName: error.codeName,
      detail: error.message ?? "",
    ),
    _ => Failure.refused(
      code: StatusCode.unknown,
      codeName: "CLIENT",
      detail: error.toString(),
    ),
  };

  String get plain => switch (this) {
    TransportFailure() => "Can't reach the server. Trying again.",
    OutdatedFailure() => "A new version is available - reload",
    LocalFailure() =>
      "This browser could not save the circle. Reopen the app to finish.",
    RefusedFailure(:final code) => switch (code) {
      StatusCode.invalidArgument =>
        "Check the name, nickname and timezone and try again.",
      StatusCode.unauthenticated =>
        "The server no longer knows this browser's membership.",
      StatusCode.notFound =>
        "This invite is no longer valid. Ask for a new link.",
      StatusCode.permissionDenied => "Only the circle's creator can do that.",
      StatusCode.resourceExhausted =>
        "The server is full. Try again later or ask the creator.",
      StatusCode.alreadyExists =>
        "This request clashed with an earlier one. Try again.",
      _ => "Something went wrong. Try again.",
    },
  };

  String get technical => switch (this) {
    TransportFailure(:final code, :final detail) => "$code $detail",
    OutdatedFailure() => "FAILED_PRECONDITION protocol",
    RefusedFailure(:final codeName, :final detail) => "$codeName $detail",
    LocalFailure(:final detail) => "LOCAL $detail",
  };
}

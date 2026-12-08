import "package:freezed_annotation/freezed_annotation.dart";
import "package:repcircle/board/model/activity.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";

part "log_key.freezed.dart";

@freezed
abstract class LogKey with _$LogKey {
  const factory LogKey({
    required String day,
    required Activity activity,
    required int seq,
  }) = _LogKey;

  const LogKey._();

  String get text => "$day/${activity.slug}/$seq";
}

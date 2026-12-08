import "package:fixnum/fixnum.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:repcircle/board/model/activity.dart";
import "package:repcircle/board/model/log_key.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";
import "package:repcircle/storage/database.dart";

part "log_entry.freezed.dart";

@freezed
abstract class LogEntry with _$LogEntry {
  const factory LogEntry({
    required String groupId,
    required String key,
    required Activity activity,
    required int amount,
    required String day,
  }) = _LogEntry;

  const LogEntry._();

  factory LogEntry.keyed({
    required String groupId,
    required LogKey key,
    required int amount,
  }) => LogEntry(
    groupId: groupId,
    key: key.text,
    activity: key.activity,
    amount: amount,
    day: key.day,
  );

  factory LogEntry.fromRow(PendingRow row) => LogEntry(
    groupId: row.groupId,
    key: row.logKey,
    activity: Activity.valueOf(row.activity) ?? Activity.ACTIVITY_UNSPECIFIED,
    amount: row.amount,
    day: row.day,
  );

  LogRequest get request =>
      LogRequest(activity: activity, amount: Int64(amount), day: day, key: key);

  String get described => "$amount ${activity.slug} on $day";

  bool before(String current) => day.compareTo(current) < 0;

  Future<void> keepIn(LocalDatabase db) => db.putPending(
    logKey: key,
    groupId: groupId,
    activity: activity.value,
    amount: amount,
    day: day,
  );

  Future<void> dropFrom(LocalDatabase db) =>
      db.dropPending(groupId: groupId, logKey: key);
}

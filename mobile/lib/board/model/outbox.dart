import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:grpc/grpc.dart";
import "package:repcircle/app/failure.dart";
import "package:repcircle/board/model/log_entry.dart";

part "outbox.freezed.dart";

@freezed
abstract class Pending with _$Pending {
  const factory Pending({
    required LogEntry entry,
    Failure? failure,
    @Default(false) bool awaitingDay,
  }) = _Pending;
}

@freezed
sealed class Notice with _$Notice {
  const factory Notice.dayOver(LogEntry entry) = DayOver;

  const factory Notice.refused(LogEntry entry, Failure failure) = LogRefused;

  const factory Notice.unsaved(Failure failure) = LogUnsaved;

  const Notice._();

  String get plain => switch (this) {
    DayOver(:final entry) =>
      "That day is over, so ${entry.described} was not counted.",
    LogRefused(:final entry, :final failure) => switch (failure) {
      RefusedFailure(code: StatusCode.invalidArgument) =>
        "${entry.described} was refused: log a whole number "
            "from 1 to 1,000,000.",
      RefusedFailure(code: StatusCode.resourceExhausted) =>
        "${entry.described} goes past today's limit, so it was not counted.",
      _ => "${entry.described} was not counted. ${failure.plain}",
    },
    LogUnsaved() =>
      "This browser could not keep the entry, so it was not sent.",
  };

  String get technical => switch (this) {
    DayOver(:final entry) => "FAILED_PRECONDITION day ${entry.day} not current",
    LogRefused(:final failure) ||
    LogUnsaved(:final failure) => failure.technical,
  };
}

@freezed
abstract class Outbox with _$Outbox {
  const factory Outbox({
    required IList<Pending> pending,
    required IList<Notice> notices,
  }) = _Outbox;

  const Outbox._();

  static const empty = Outbox(pending: IListConst([]), notices: IListConst([]));

  bool holds(LogEntry entry) => pending.any((p) => p.entry == entry);

  IList<Pending> of(String groupId) =>
      pending.where((p) => p.entry.groupId == groupId).toIList();

  Outbox withEntry(LogEntry entry) => holds(entry)
      ? this
      : copyWith(pending: pending.add(Pending(entry: entry)));

  Outbox failing(LogEntry entry, Failure failure) =>
      _replacing(entry, Pending(entry: entry, failure: failure));

  Outbox awaitingDay(LogEntry entry) =>
      _replacing(entry, Pending(entry: entry, awaitingDay: true));

  Outbox resending(LogEntry entry) => _replacing(entry, Pending(entry: entry));

  IList<LogEntry> awaitingIn(String groupId) => pending
      .where((p) => p.awaitingDay && p.entry.groupId == groupId)
      .map((p) => p.entry)
      .toIList();

  Outbox _replacing(LogEntry entry, Pending replacement) => copyWith(
    pending: pending.map((p) => p.entry == entry ? replacement : p).toIList(),
  );

  Outbox without(LogEntry entry) =>
      copyWith(pending: pending.removeWhere((p) => p.entry == entry));

  Outbox noting(LogEntry entry, Notice notice) =>
      without(entry).warning(notice);

  Outbox warning(Notice notice) => copyWith(notices: notices.add(notice));

  Outbox dismissing(Notice notice) => copyWith(notices: notices.remove(notice));
}

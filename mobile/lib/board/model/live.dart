import "package:freezed_annotation/freezed_annotation.dart";
import "package:repcircle/app/failure.dart";
import "package:repcircle/gen/repcircle/v1/board.pb.dart";

part "live.freezed.dart";

@freezed
sealed class Live with _$Live {
  const factory Live.idle() = LiveIdle;

  const factory Live.connecting({Snapshot? last}) = LiveConnecting;

  const factory Live.live(Snapshot snapshot) = LiveOpen;

  const factory Live.reconnecting({
    Snapshot? last,
    required Failure failure,
    required Duration wait,
  }) = LiveReconnecting;

  const Live._();

  Snapshot? get shown => switch (this) {
    LiveIdle() => null,
    LiveConnecting(:final last) || LiveReconnecting(:final last) => last,
    LiveOpen(:final snapshot) => snapshot,
  };

  Live get retrying => Live.connecting(last: shown);

  Live dropped(Failure failure, Duration wait) =>
      Live.reconnecting(last: shown, failure: failure, wait: wait);
}

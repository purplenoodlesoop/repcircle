import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";

final class Backoff {
  const Backoff({required this.steps});

  final IList<Duration> steps;

  Iterable<Duration> get delays sync* {
    yield* steps;
    while (true) {
      yield steps.last;
    }
  }
}

final backoff = Store<Backoff>.accum(
  (_) => const Backoff(
    steps: IListConst([
      Duration(seconds: 5),
      Duration(seconds: 10),
      Duration(seconds: 20),
      Duration(seconds: 40),
      Duration(seconds: 60),
    ]),
  ),
  debugLabel: "backoff",
);

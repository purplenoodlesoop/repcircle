import "package:drift/drift.dart";
import "package:drift/native.dart";

final class Opener {
  const Opener();

  QueryExecutor open() => NativeDatabase.memory();
}

import "package:caffeine/caffeine.dart";
import "package:drift/drift.dart";
import "package:repcircle/storage/opener_native.dart"
    if (dart.library.js_interop) "package:repcircle/storage/opener_web.dart";

part "database.g.dart";

@DriftDatabase(include: {"local.drift"})
final class LocalDatabase extends _$LocalDatabase {
  LocalDatabase(super.e);

  @override
  int get schemaVersion => 1;
}

final database = Store<LocalDatabase>.accum((ctx) {
  final db = LocalDatabase(const Opener().open());
  ctx.on(ctx.dispose, (_) async* {
    await db.close();
  });
  return db;
}, debugLabel: "database");

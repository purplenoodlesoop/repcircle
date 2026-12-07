import "package:drift/drift.dart";
import "package:drift/wasm.dart";

final class Opener {
  const Opener();

  QueryExecutor open() => DatabaseConnection.delayed(
    Future(() async {
      final opened = await WasmDatabase.open(
        databaseName: "repcircle",
        sqlite3Uri: Uri.parse("sqlite3.wasm"),
        driftWorkerUri: Uri.parse("drift_worker.js"),
      );
      return opened.resolvedExecutor;
    }),
  );
}

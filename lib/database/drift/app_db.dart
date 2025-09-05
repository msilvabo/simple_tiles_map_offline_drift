import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

part 'app_db.g.dart';

class Tiles extends Table {
  TextColumn get source => text()();
  IntColumn get z => integer()();
  IntColumn get x => integer()();
  IntColumn get y => integer()();
  BlobColumn get bytes => blob()();
  TextColumn get etag => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {source, z, x, y};
}

@DriftDatabase(tables: [Tiles])
class AppDb extends _$AppDb {
  AppDb({String? dbName}) : super(_openConnection(dbName));

  @override
  int get schemaVersion => 1;

  Future<Uint8List?> getTile(String source, int z, int x, int y) async {
    final tile = await (select(tiles)
          ..where((t) =>
              t.source.equals(source) &
              t.z.equals(z) &
              t.x.equals(x) &
              t.y.equals(y)))
        .getSingleOrNull();

    return tile?.bytes;
  }

  Future<void> upsertTile({
    required String source,
    required int z,
    required int x,
    required int y,
    required Uint8List bytes,
    String? etag,
  }) async {
    await into(tiles).insertOnConflictUpdate(
      TilesCompanion.insert(
        source: source,
        z: z,
        x: x,
        y: y,
        bytes: bytes,
        etag: Value(etag),
      ),
    );
  }

  Future<int> purgeOlderThan(Duration age) async {
    final threshold = DateTime.now().subtract(age);
    final query = delete(tiles)..where((t) => t.createdAt.isSmallerThanValue(threshold));
    return await query.go();
  }

  Future<void> clearAll() async {
    await delete(tiles).go();
  }
}

LazyDatabase _openConnection(String? dbName) {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, dbName ?? 'tiles_cache.db'));
    return NativeDatabase(file);
  });
}
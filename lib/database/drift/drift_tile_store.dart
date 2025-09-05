// lib/src/batabase/drift/drift_tile_store.dart
import 'dart:typed_data';
import '../tile_store.dart';
import 'app_db.dart';

class DriftTileStore implements TileStore {
  DriftTileStore({this.dbName});
  final String? dbName;

  late final AppDb _db;

  @override
  Future<void> init() async {
    _db = AppDb(dbName: dbName);
  }

  @override
  Future<void> close() => _db.close();

  @override
  Future<void> clearAll() => _db.clearAll();

  @override
  Future<Uint8List?> getTile(String source, int z, int x, int y) {
    return _db.getTile(source, z, x, y);
  }

  @override
  Future<void> putTile(
    String source,
    int z,
    int x,
    int y,
    Uint8List bytes, {
    String? etag,
  }) async {
    await _db.upsertTile(
      source: source,
      z: z,
      x: x,
      y: y,
      bytes: bytes,
      etag: etag,
    );
  }

  @override
  Future<int> purgeOlderThan(Duration age) => _db.purgeOlderThan(age);
}

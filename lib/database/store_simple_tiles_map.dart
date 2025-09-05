import 'dart:typed_data';
import 'tile_store.dart';
import 'drift/drift_tile_store.dart';

class StoreSimpleTilesMap {
  static StoreSimpleTilesMap? _instance;
  final TileStore _store;

  StoreSimpleTilesMap._(this._store);

  /// Factory method para crear o obtener la instancia
  static Future<StoreSimpleTilesMap> create({String? dbName}) async {
    if (_instance == null) {
      final impl = DriftTileStore(dbName: dbName);
      await impl.init();
      _instance = StoreSimpleTilesMap._(impl);
    }
    return _instance!;
  }

  /// Getter para la instancia (debe llamarse a create() primero)
  static StoreSimpleTilesMap get instance {
    if (_instance == null) {
      throw Exception('StoreSimpleTilesMap no ha sido inicializado. Llama a create() primero.');
    }
    return _instance!;
  }

  Future<Uint8List?> read(String source, int z, int x, int y) =>
      _store.getTile(source, z, x, y);

  Future<void> write(
    String source,
    int z,
    int x,
    int y,
    Uint8List bytes, {
    String? etag,
  }) =>
      _store.putTile(source, z, x, y, bytes, etag: etag);

  Future<int> purge({Duration olderThan = const Duration(days: 30)}) =>
      _store.purgeOlderThan(olderThan);

  Future<void> clearAll() => _store.clearAll();

  Future<void> close() => _store.close();
}
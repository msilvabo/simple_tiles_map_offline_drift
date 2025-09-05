// lib/src/batabase/tile_store.dart
import 'dart:typed_data';

abstract class TileStore {
  Future<void> init();
  Future<Uint8List?> getTile(String source, int z, int x, int y);
  Future<void> putTile(
    String source,
    int z,
    int x,
    int y,
    Uint8List bytes, {
    String? etag,
  });
  Future<int> purgeOlderThan(Duration age);
  Future<void> clearAll();
  Future<void> close();
}

import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:simple_tiles_map_offline_drift/database/store_simple_tiles_map.dart';

class TileCacheManager {
  static final TileCacheManager _instance = TileCacheManager._internal();
  late StoreSimpleTilesMap _store;

  factory TileCacheManager() {
    return _instance;
  }

  TileCacheManager._internal();

  Future<void> initialize({String? dbName}) async {
    _store = await StoreSimpleTilesMap.create(dbName: dbName);
  }

  Future<Uint8List?> getTileBytes(String urlTemplate, int z, int x, int y) async {
    try {
      // Primero intentar desde la base de datos
      final cachedBytes = await _store.read(urlTemplate, z, x, y);
      if (cachedBytes != null && cachedBytes.isNotEmpty) {
        return cachedBytes;
      }

      // Si no está en cache, descargar
      final url = _buildUrl(urlTemplate, z, x, y);
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        // Guardar en cache para próxima vez
        await _store.write(urlTemplate, z, x, y, Uint8List.fromList(bytes));
        return bytes;
      }
    } catch (e) {
      print('Error en TileCacheManager: $e');
    }
    return null;
  }

  String _buildUrl(String template, int z, int x, int y) {
    return template
        .replaceAll('{z}', z.toString())
        .replaceAll('{x}', x.toString())
        .replaceAll('{y}', y.toString())
        .replaceAll('{s}', _getSubdomain(x, y));
  }

  String _getSubdomain(int x, int y) {
    final subdomains = ['a', 'b', 'c'];
    final index = (x + y) % subdomains.length;
    return subdomains[index];
  }

  Future<void> clearCache() => _store.clearAll();
  Future<int> purgeOldTiles(Duration age) => _store.purge(olderThan: age);
}
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:simple_tiles_map_offline_drift/simple_tiles_map_offline.dart';
import 'package:simple_tiles_map_offline_drift/tile_cache_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await TileCacheManager().initialize(dbName: 'tiles_cache');

    runApp(const MyApp());
  } catch (e, stack) {
    print('ERROR: $e');
    print('STACK: $stack');
    runApp(MaterialApp(
      home: Scaffold(
        body: Center(child: Text('Error: $e')),
      ),
    ));
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    LatLng? mapCenter = const LatLng(-16.480954, -68.189594);
    MapOptions mapOptions = MapOptions(
      initialCenter: mapCenter,
      maxZoom: 19,
      minZoom: 5,
    );
    return MaterialApp(
      title: 'Tiles Basemap',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Mapa Base ${TypeMap.stamenWater}'),
        ),
        body: Column(
          children: [
            SimpleTilesMapOffline(
              typeMap: TypeMap.osm,
              mapOptions: mapOptions,
            ),
          ],
        ),
      ),
    );
  }
}

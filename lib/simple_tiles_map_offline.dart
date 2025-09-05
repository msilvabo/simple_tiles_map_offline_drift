import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_tile_caching/flutter_map_tile_caching.dart';

enum TypeMap {
  osm,
  osmHot,
  osmFr,
  cartoMapPositron,
  cartoMapDark,
  stamenTerrain,
  stamenToner,
  stamenWater,
  google,
  googleHybrid,
  googleSatellite,
  esriSatellite,
  esriStreets,
  esriTopo,
}

// ignore: must_be_immutable
class SimpleTilesMapOffline extends StatelessWidget {
  TypeMap typeMap;
  MapOptions mapOptions;
  String? attrib;
  List<Widget>? layers = [];
  List<WMSTileLayerOptions>? wmsLayerOptions = [];
  MapController? mapController;
  String? packageId;
  int? cachedValidDuration;

  SimpleTilesMapOffline({
    super.key,
    required this.typeMap,
    required this.mapOptions,
    this.layers,
    this.wmsLayerOptions,
    this.attrib,
    this.mapController,
    this.packageId,
    this.cachedValidDuration,
  });

  @override
  Widget build(BuildContext context) {
    layers = layers ?? [];
    wmsLayerOptions = wmsLayerOptions ?? [];
    mapController = mapController ?? MapController();
    attrib = attrib ?? '| SimpleTilesMap';
    return addBaseLayer();
  }

  Widget addBaseLayer() {
    List<Widget> listLayers = [];
    TileLayer tileLayer = TileLayer(
      urlTemplate: _setTypeMap(typeMap),
      subdomains: _getSubdomains(typeMap),
      userAgentPackageName: packageId ?? "com.simpletilesmapoffline.app",
      // Elimina completamente la línea de tileProvider
    );
    listLayers.add(tileLayer);

    for (var lWms in wmsLayerOptions!) {
      listLayers.add(_setOfflineWmsLayer(lWms));
    }

    for (var l in layers!) {
      listLayers.add(l);
    }
    listLayers.add(Atribuciones.defaultWidget(
      source: attrib.toString(),
      typeMap: typeMap,
      onSourceTapped: () {},
    ));

    return Flexible(
      child: FlutterMap(
        mapController: mapController,
        options: mapOptions,
        children: listLayers,
      ),
    );
  }

  String _setTypeMap(TypeMap t) => (switch (t) {
        TypeMap.google => TileProviders.urlGoogle,
        TypeMap.googleSatellite => TileProviders.urlGoogleSatellite,
        TypeMap.googleHybrid => TileProviders.urlGoogleHybrid,
        TypeMap.osm => TileProviders.urlOsm,
        TypeMap.osmFr => TileProviders.urlOsmFr,
        TypeMap.osmHot => TileProviders.urlOsmHot,
        TypeMap.cartoMapDark => TileProviders.urlCartoMapDark,
        TypeMap.cartoMapPositron => TileProviders.urlCartoMapPositron,
        TypeMap.stamenTerrain => TileProviders.urlStamenTerrain,
        TypeMap.stamenToner => TileProviders.urlStamenToner,
        TypeMap.stamenWater => TileProviders.urlStamenWater,
        TypeMap.esriSatellite => TileProviders.urlEsriSatellite,
        TypeMap.esriStreets => TileProviders.urlEsriStreets,
        TypeMap.esriTopo => TileProviders.urlEsriTopo,
      });

  List<String> _getSubdomains(TypeMap t) => (switch (t) {
        TypeMap.google => [],
        TypeMap.googleSatellite => [],
        TypeMap.googleHybrid => [],
        _ => ['a', 'b', 'c'],
      });

  Widget _setOfflineWmsLayer(WMSTileLayerOptions lWms) => TileLayer(
      wmsOptions: lWms,
      tileProvider: const FMTCStore("OfflineMap").getTileProvider(
          settings: FMTCTileProviderSettings(
        behavior: CacheBehavior.cacheFirst,
        maxStoreLength: 20000,
        cachedValidDuration: Duration(days: cachedValidDuration ?? 200),
        errorHandler: (exception) {
          debugPrint("ERROR: $exception");
        },
      )));
}

class Atribuciones {
  Atribuciones();
  static Widget defaultWidget({
    required String source,
    required TypeMap typeMap,
    void Function()? onSourceTapped,
    TextStyle sourceTextStyle =
        const TextStyle(color: Color(0xFF0078a8), fontSize: 10),
    Alignment alignment = Alignment.bottomLeft,
  }) =>
      Align(
        alignment: alignment,
        child: ColoredBox(
          color: const Color(0xCCFFFFFF),
          child: GestureDetector(
            onTap: onSourceTapped,
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MouseRegion(
                    cursor: onSourceTapped == null
                        ? MouseCursor.defer
                        : SystemMouseCursors.click,
                    child: Text(
                      "${_setAttrib(typeMap)} $source",
                      style: onSourceTapped == null ? null : sourceTextStyle,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

  static String _setAttrib(TypeMap t) => (switch (t) {
        TypeMap.google => Attrib.google,
        TypeMap.googleSatellite => Attrib.google,
        TypeMap.googleHybrid => Attrib.google,
        TypeMap.osm => Attrib.osm,
        TypeMap.osmFr => Attrib.osm,
        TypeMap.osmHot => Attrib.osm,
        TypeMap.cartoMapDark => Attrib.carto,
        TypeMap.cartoMapPositron => Attrib.carto,
        TypeMap.stamenTerrain => Attrib.stamen,
        TypeMap.stamenToner => Attrib.stamen,
        TypeMap.stamenWater => Attrib.stamen,
        TypeMap.esriSatellite => Attrib.esri,
        TypeMap.esriStreets => Attrib.esri,
        TypeMap.esriTopo => Attrib.esri,
      });
}

class Attrib {
  static const String google = "GoogleMaps",
      osm = "OpenStreetMap",
      carto = "CartoMap",
      stamen = "Stamen",
      esri = "Esri";
}

class TileProviders {
  static const String urlGoogle =
          "http://mt1.google.com/vt/lyrs=r&x={x}&y={y}&z={z}",
      urlGoogleSatellite =
          "http://www.google.cn/maps/vt?lyrs=s@189&gl=cn&x={x}&y={y}&z={z}",
      urlGoogleHybrid = "http://mt{s}.google.com/vt/lyrs=s,h&x={x}&y={y}&z={z}",
      urlGoogleTerrain =
          "http://mt0.google.com/vt/lyrs=t&hl=en&x={x}&y={y}&z={z}",
      urlOsm = "https://{s}.tile.osm.org/{z}/{x}/{y}.png",
      urlOsmHot = "http://{s}.tile.openstreetmap.fr/hot/{z}/{x}/{y}.png",
      urlOsmFr = "http://{s}.tile.openstreetmap.fr/osmfr/{z}/{x}/{y}.png",
      urlCartoMapPositron =
          "https://cartodb-basemaps-a.global.ssl.fastly.net/light_all/{z}/{x}/{y}.png",
      urlCartoMapDark =
          "http://a.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}.png",
      urlStamenTerrain = "http://a.tile.stamen.com/terrain/{z}/{x}/{y}.png",
      urlStamenToner = "http://tile.stamen.com/toner/{z}/{x}/{y}.png",
      urlStamenWater = "http://tile.stamen.com/watercolor/{z}/{x}/{y}.jpg",
      urlEsriSatellite =
          "https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}",
      urlEsriStreets =
          "https://server.arcgisonline.com/ArcGIS/rest/services/World_Street_Map/MapServer/tile/{z}/{y}/{x}",
      urlEsriTopo =
          "https://server.arcgisonline.com/ArcGIS/rest/services/World_Topo_Map/MapServer/tile/{z}/{y}/{x}";
}

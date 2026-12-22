import 'package:flutter/widgets.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

/// Sustituye el mapa nativo, que no existe en las pruebas de widgets.
class FakeGoogleMaps extends GoogleMapsFlutterPlatform
    with MockPlatformInterfaceMixin {
  Set<Marker> markers = {};

  @override
  Widget buildViewWithConfiguration(
    int creationId,
    void Function(int) onPlatformViewCreated, {
    required MapWidgetConfiguration widgetConfiguration,
    MapConfiguration mapConfiguration = const MapConfiguration(),
    MapObjects mapObjects = const MapObjects(),
  }) {
    markers = mapObjects.markers;
    return const SizedBox.expand();
  }
}

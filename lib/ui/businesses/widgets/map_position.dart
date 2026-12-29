import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../config/map_config.dart';
import '../../../domain/models/business.dart';

extension BusinessPosition on Business {
  LatLng get position => LatLng(latitude, longitude);
}

/// Dónde abre el mapa: en el primer negocio o, si no hay, en [MapConfig].
LatLng initialMapPosition(List<Business> businesses) => businesses.isEmpty
    ? const LatLng(MapConfig.initialLatitude, MapConfig.initialLongitude)
    : businesses.first.position;

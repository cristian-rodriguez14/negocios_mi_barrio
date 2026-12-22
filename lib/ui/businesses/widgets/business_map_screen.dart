import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../config/map_config.dart';
import '../../../domain/models/business.dart';
import 'businesses_builder.dart';

class BusinessMapScreen extends StatelessWidget {
  const BusinessMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BusinessesBuilder(
      builder: (context, businesses) => GoogleMap(
        initialCameraPosition: CameraPosition(
          target: businesses.isEmpty
              ? const LatLng(
                  MapConfig.initialLatitude,
                  MapConfig.initialLongitude,
                )
              : _positionOf(businesses.first),
          zoom: MapConfig.initialZoom,
        ),
        markers: {
          for (final business in businesses)
            Marker(
              markerId: MarkerId(business.id),
              position: _positionOf(business),
              infoWindow: InfoWindow(
                title: business.name,
                snippet: business.address,
              ),
            ),
        },
      ),
    );
  }

  static LatLng _positionOf(Business business) =>
      LatLng(business.latitude, business.longitude);
}

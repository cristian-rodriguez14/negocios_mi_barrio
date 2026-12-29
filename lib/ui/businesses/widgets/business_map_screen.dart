import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../config/map_config.dart';
import 'businesses_builder.dart';
import 'map_position.dart';

class BusinessMapScreen extends StatelessWidget {
  const BusinessMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BusinessesBuilder(
      builder: (context, businesses) => GoogleMap(
        initialCameraPosition: CameraPosition(
          target: initialMapPosition(businesses),
          zoom: MapConfig.initialZoom,
        ),
        markers: {
          for (final business in businesses)
            Marker(
              markerId: MarkerId(business.id),
              position: business.position,
              infoWindow: InfoWindow(
                title: business.name,
                snippet: business.address,
              ),
            ),
        },
      ),
    );
  }
}

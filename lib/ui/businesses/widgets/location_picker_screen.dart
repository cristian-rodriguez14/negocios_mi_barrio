import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../config/map_config.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Mapa para elegir un punto. Al cerrarse devuelve el [LatLng] elegido.
class LocationPickerScreen extends StatefulWidget {
  const LocationPickerScreen({
    super.key,
    required this.initialPosition,
    this.selected,
  });

  final LatLng initialPosition;
  final LatLng? selected;

  @override
  State<LocationPickerScreen> createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends State<LocationPickerScreen> {
  late LatLng? _selected = widget.selected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selected = _selected;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.pointLabel)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(l10n.pointHelp),
          ),
          Expanded(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: selected ?? widget.initialPosition,
                zoom: MapConfig.initialZoom,
              ),
              onTap: (position) => setState(() => _selected = position),
              markers: {
                if (selected != null)
                  Marker(
                    markerId: const MarkerId('selected'),
                    position: selected,
                  ),
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: selected == null
                      ? null
                      : () => Navigator.pop(context, selected),
                  child: Text(l10n.usePoint),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

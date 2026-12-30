import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../l10n/generated/app_localizations.dart';
import 'location_picker_screen.dart';

/// Campo obligatorio que abre el mapa para elegir dónde queda el negocio.
class LocationField extends StatelessWidget {
  const LocationField({
    super.key,
    required this.initialMapPosition,
    this.initialValue,
    required this.onChanged,
  });

  final LatLng initialMapPosition;
  final LatLng? initialValue;
  final ValueChanged<LatLng> onChanged;

  Future<void> _pick(FormFieldState<LatLng> field) async {
    final position = await Navigator.of(field.context).push(
      MaterialPageRoute<LatLng>(
        builder: (context) => LocationPickerScreen(
          initialPosition: initialMapPosition,
          selected: field.value,
        ),
      ),
    );
    if (position == null || !field.mounted) return;
    field.didChange(position);
    if (field.hasError) field.validate();
    onChanged(position);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return FormField<LatLng>(
      initialValue: initialValue,
      validator: (value) => value == null ? l10n.pointRequired : null,
      builder: (field) => InputDecorator(
        decoration: InputDecoration(
          labelText: l10n.pointLabel,
          errorText: field.errorText,
        ),
        child: Row(
          spacing: 8,
          children: [
            if (field.value != null) ...[
              const Icon(Icons.place),
              Expanded(child: Text(l10n.pointChosen)),
            ],
            TextButton.icon(
              onPressed: () => _pick(field),
              icon: const Icon(Icons.map_outlined),
              label: Text(
                field.value == null ? l10n.choosePoint : l10n.changePoint,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

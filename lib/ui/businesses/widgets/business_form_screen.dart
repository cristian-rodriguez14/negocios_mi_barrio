import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../../domain/models/business_category.dart';
import '../../../domain/models/opening_hours.dart';
import '../../../domain/models/save_result.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/business_form_view_model.dart';
import 'business_category_style.dart';
import 'location_field.dart';
import 'map_position.dart';
import 'opening_hours_field.dart';

/// Los mismos límites que valida `firestore.rules`.
const _maxNameLength = 100;
const _maxAddressLength = 200;

/// Formulario para agregar un negocio o corregir uno existente.
class BusinessFormScreen extends StatefulWidget {
  const BusinessFormScreen({super.key, required this.initialMapPosition});

  final LatLng initialMapPosition;

  @override
  State<BusinessFormScreen> createState() => _BusinessFormScreenState();
}

class _BusinessFormScreenState extends State<BusinessFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _editing = context.read<BusinessFormViewModel>().editing;
  late final _name = TextEditingController(text: _editing?.name);
  late final _address = TextEditingController(text: _editing?.address);
  late BusinessCategory? _category = _editing?.category;
  late LatLng? _position = _editing?.position;
  late OpeningHours _openingHours =
      _editing?.openingHours ?? const OpeningHours({});

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final position = _position!;

    final status = await context.read<BusinessFormViewModel>().submit(
      name: _name.text.trim(),
      category: _category!,
      address: _address.text.trim(),
      latitude: position.latitude,
      longitude: position.longitude,
      openingHours: _openingHours,
    );
    if (status == null || !mounted) return;

    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(switch (status) {
          SaveStatus.synced =>
            _editing == null ? l10n.businessSaved : l10n.businessUpdated,
          SaveStatus.pending => l10n.savePending,
        }),
      ),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.watch<BusinessFormViewModel>();
    final failure = viewModel.failure;

    String? required(String? value) =>
        (value ?? '').trim().isEmpty ? l10n.fieldRequired : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(_editing == null ? l10n.addBusiness : l10n.editBusiness),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16,
              children: [
                TextFormField(
                  controller: _name,
                  decoration: InputDecoration(
                    labelText: l10n.name,
                    counterText: '',
                  ),
                  maxLength: _maxNameLength,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  validator: required,
                ),
                DropdownButtonFormField<BusinessCategory>(
                  value: _category,
                  decoration: InputDecoration(labelText: l10n.category),
                  items: [
                    for (final category in BusinessCategory.values)
                      DropdownMenuItem(
                        value: category,
                        child: Row(
                          spacing: 12,
                          children: [
                            Icon(category.icon),
                            Text(category.label(l10n)),
                          ],
                        ),
                      ),
                  ],
                  onChanged: (category) => _category = category,
                  validator: (value) =>
                      value == null ? l10n.fieldRequired : null,
                ),
                TextFormField(
                  controller: _address,
                  decoration: InputDecoration(
                    labelText: l10n.address,
                    counterText: '',
                  ),
                  maxLength: _maxAddressLength,
                  textCapitalization: TextCapitalization.words,
                  validator: required,
                ),
                LocationField(
                  initialMapPosition: widget.initialMapPosition,
                  initialValue: _position,
                  onChanged: (position) => _position = position,
                ),
                OpeningHoursField(
                  value: _openingHours,
                  onChanged: (hours) => setState(() => _openingHours = hours),
                ),
                if (failure != null)
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      switch (failure) {
                        SaveFailure.permissionDenied =>
                          l10n.businessPermissionDenied,
                        SaveFailure.unknown => l10n.businessSaveError,
                      },
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                FilledButton(
                  onPressed: viewModel.isSubmitting ? null : _submit,
                  child: viewModel.isSubmitting
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.saveBusiness),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

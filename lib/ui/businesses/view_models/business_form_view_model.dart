import 'package:flutter/foundation.dart';

import '../../../data/repositories/business_repository.dart';
import '../../../domain/models/business.dart';
import '../../../domain/models/business_category.dart';
import '../../../domain/models/opening_hours.dart';
import '../../../domain/models/save_result.dart';

/// Estado de envío del formulario para agregar o corregir un negocio.
class BusinessFormViewModel extends ChangeNotifier {
  BusinessFormViewModel(this._repository, {this.editing});

  final BusinessRepository _repository;

  /// Negocio que se corrige; `null` si se agrega uno nuevo.
  final Business? editing;

  bool get isSubmitting => _isSubmitting;
  bool _isSubmitting = false;

  SaveFailure? get failure => _failure;
  SaveFailure? _failure;

  bool _disposed = false;

  /// Devuelve `null` si no se guardó; el motivo queda en [failure].
  Future<SaveStatus?> submit({
    required String name,
    required BusinessCategory category,
    required String address,
    required double latitude,
    required double longitude,
    required OpeningHours openingHours,
  }) async {
    if (_isSubmitting) return null;
    _isSubmitting = true;
    _failure = null;
    notifyListeners();

    SaveStatus? status;
    try {
      status = switch (editing) {
        null => await _repository.addBusiness(
          name: name,
          category: category,
          address: address,
          latitude: latitude,
          longitude: longitude,
          openingHours: openingHours,
        ),
        final editing => await _repository.updateBusiness(
          Business(
            id: editing.id,
            name: name,
            category: category,
            address: address,
            latitude: latitude,
            longitude: longitude,
            openingHours: openingHours,
            isActive: editing.isActive,
          ),
        ),
      };
    } on SaveFailure catch (failure) {
      _failure = failure;
    }

    _isSubmitting = false;
    // El usuario pudo volver atrás mientras se guardaba.
    if (!_disposed) notifyListeners();
    return status;
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

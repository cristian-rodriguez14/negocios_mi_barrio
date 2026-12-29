import 'package:flutter/foundation.dart';

import '../../../data/repositories/business_repository.dart';
import '../../../domain/models/business_category.dart';
import '../../../domain/models/business_save.dart';
import '../../../domain/models/opening_hours.dart';

/// Estado de envío del formulario para agregar un negocio.
class BusinessFormViewModel extends ChangeNotifier {
  BusinessFormViewModel(this._repository);

  final BusinessRepository _repository;

  bool get isSubmitting => _isSubmitting;
  bool _isSubmitting = false;

  BusinessSaveFailure? get failure => _failure;
  BusinessSaveFailure? _failure;

  bool _disposed = false;

  /// Devuelve `null` si no se guardó; el motivo queda en [failure].
  Future<BusinessSaveStatus?> submit({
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

    BusinessSaveStatus? status;
    try {
      status = await _repository.addBusiness(
        name: name,
        category: category,
        address: address,
        latitude: latitude,
        longitude: longitude,
        openingHours: openingHours,
      );
    } on BusinessSaveFailure catch (failure) {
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

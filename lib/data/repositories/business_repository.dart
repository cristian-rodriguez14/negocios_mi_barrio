import '../../domain/models/business.dart';
import '../../domain/models/business_category.dart';
import '../../domain/models/business_save.dart';
import '../../domain/models/opening_hours.dart';

/// Única fuente de verdad de los negocios para el resto de la app.
abstract interface class BusinessRepository {
  /// Emite la lista completa al suscribirse y cada vez que cambia.
  Stream<List<Business>> watchBusinesses();

  /// Guarda un negocio nuevo a nombre del usuario actual.
  ///
  /// Lanza un [BusinessSaveFailure] si no se pudo guardar.
  Future<BusinessSaveStatus> addBusiness({
    required String name,
    required BusinessCategory category,
    required String address,
    required double latitude,
    required double longitude,
    required OpeningHours openingHours,
  });
}

import '../../domain/models/business.dart';
import '../../domain/models/business_category.dart';
import '../../domain/models/opening_hours.dart';
import '../../domain/models/save_result.dart';

/// Única fuente de verdad de los negocios para el resto de la app.
abstract interface class BusinessRepository {
  /// Emite todos los negocios, también los eliminados, al suscribirse y cada
  /// vez que cambian.
  Stream<List<Business>> watchBusinesses();

  /// Guarda un negocio nuevo a nombre del usuario actual.
  ///
  /// Lanza un [SaveFailure] si no se pudo guardar.
  Future<SaveStatus> addBusiness({
    required String name,
    required BusinessCategory category,
    required String address,
    required double latitude,
    required double longitude,
    required OpeningHours openingHours,
  });

  /// Corrige los datos del negocio con el mismo ID, sin cambiar su estado.
  ///
  /// Lanza un [SaveFailure] si no se pudo guardar.
  Future<SaveStatus> updateBusiness(Business business);

  /// Elimina o restaura un negocio cambiando su estado, sin borrar sus datos.
  ///
  /// Lanza un [SaveFailure] si no se pudo guardar.
  Future<SaveStatus> setBusinessActive(String id, {required bool isActive});
}

import '../../domain/models/business.dart';

/// Única fuente de verdad de los negocios para el resto de la app.
abstract interface class BusinessRepository {
  /// Emite la lista completa al suscribirse y cada vez que cambia.
  Stream<List<Business>> watchBusinesses();
}

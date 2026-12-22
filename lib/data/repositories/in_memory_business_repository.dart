import '../../domain/models/business.dart';
import 'business_repository.dart';

/// Repositorio con datos fijos, para desarrollo y pruebas.
class InMemoryBusinessRepository implements BusinessRepository {
  const InMemoryBusinessRepository(this._businesses);

  final List<Business> _businesses;

  @override
  Stream<List<Business>> watchBusinesses() => Stream.value(_businesses);
}

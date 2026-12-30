import 'dart:async';

import '../../domain/models/business.dart';
import '../../domain/models/business_category.dart';
import '../../domain/models/opening_hours.dart';
import '../../domain/models/save_result.dart';
import 'business_repository.dart';

/// Negocios en memoria, para desarrollo y pruebas. Los que se agregan se
/// pierden al cerrar la app.
class InMemoryBusinessRepository implements BusinessRepository {
  InMemoryBusinessRepository(List<Business> businesses)
    : _businesses = businesses;

  List<Business> _businesses;
  final _changes = StreamController<List<Business>>.broadcast();

  @override
  Stream<List<Business>> watchBusinesses() => Stream.multi((listener) {
    listener.add(_businesses);
    final subscription = _changes.stream.listen(listener.add);
    listener.onCancel = subscription.cancel;
  });

  @override
  Future<SaveStatus> addBusiness({
    required String name,
    required BusinessCategory category,
    required String address,
    required double latitude,
    required double longitude,
    required OpeningHours openingHours,
  }) async {
    _businesses = [
      ..._businesses,
      Business(
        id: 'nuevo-${_businesses.length + 1}',
        name: name,
        category: category,
        address: address,
        latitude: latitude,
        longitude: longitude,
        openingHours: openingHours,
      ),
    ];
    _changes.add(_businesses);
    return SaveStatus.synced;
  }

  @override
  Future<SaveStatus> updateBusiness(Business business) async => _replace(
    business.id,
    (current) => business.copyWith(isActive: current.isActive),
  );

  @override
  Future<SaveStatus> setBusinessActive(
    String id, {
    required bool isActive,
  }) async => _replace(id, (current) => current.copyWith(isActive: isActive));

  SaveStatus _replace(String id, Business Function(Business current) change) {
    _businesses = [
      for (final business in _businesses)
        business.id == id ? change(business) : business,
    ];
    _changes.add(_businesses);
    return SaveStatus.synced;
  }
}

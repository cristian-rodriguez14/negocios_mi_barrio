import 'dart:async';

import '../../domain/models/business.dart';
import '../../domain/models/business_category.dart';
import '../../domain/models/business_save.dart';
import '../../domain/models/opening_hours.dart';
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
  Future<BusinessSaveStatus> addBusiness({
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
    return BusinessSaveStatus.synced;
  }
}

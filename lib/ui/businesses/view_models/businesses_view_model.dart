import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/business_repository.dart';
import '../../../domain/models/business.dart';
import '../../../domain/models/save_result.dart';

/// Estado compartido por el mapa, la lista y la administración de negocios.
class BusinessesViewModel extends ChangeNotifier {
  BusinessesViewModel(this._repository) {
    _subscribe();
  }

  final BusinessRepository _repository;
  StreamSubscription<List<Business>>? _subscription;

  /// Los que se muestran a todos; `null` mientras llega la primera respuesta.
  List<Business>? get businesses =>
      _all?.where((business) => business.isActive).toList();

  /// Incluye los eliminados, para administrarlos.
  List<Business>? get allBusinesses => _all;
  List<Business>? _all;

  bool get hasError => _hasError;
  bool _hasError = false;

  Future<SaveStatus> setActive(Business business, {required bool isActive}) =>
      _repository.setBusinessActive(business.id, isActive: isActive);

  void retry() {
    _hasError = false;
    _all = null;
    notifyListeners();
    _subscribe();
  }

  void _subscribe() {
    unawaited(_subscription?.cancel());
    _subscription = _repository.watchBusinesses().listen(
      (businesses) {
        _all = businesses;
        _hasError = false;
        notifyListeners();
      },
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('Error al cargar negocios: $error\n$stackTrace');
        _hasError = true;
        notifyListeners();
      },
    );
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }
}

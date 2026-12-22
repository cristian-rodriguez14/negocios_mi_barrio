import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/business_repository.dart';
import '../../../domain/models/business.dart';

/// Estado compartido por el mapa y la lista de negocios.
class BusinessesViewModel extends ChangeNotifier {
  BusinessesViewModel(this._repository) {
    _subscribe();
  }

  final BusinessRepository _repository;
  StreamSubscription<List<Business>>? _subscription;

  /// `null` mientras llega la primera respuesta.
  List<Business>? get businesses => _businesses;
  List<Business>? _businesses;

  bool get hasError => _hasError;
  bool _hasError = false;

  void retry() {
    _hasError = false;
    _businesses = null;
    notifyListeners();
    _subscribe();
  }

  void _subscribe() {
    unawaited(_subscription?.cancel());
    _subscription = _repository.watchBusinesses().listen(
      (businesses) {
        _businesses = businesses;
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

import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/user_repository.dart';
import '../../../domain/models/save_result.dart';
import '../../../domain/models/user_account.dart';
import '../../../utils/search_text.dart';

/// Estado de la gestión de usuarios, solo para super admins.
class UsersViewModel extends ChangeNotifier {
  UsersViewModel(this._repository) {
    _subscribe();
  }

  final UserRepository _repository;
  StreamSubscription<List<UserAccount>>? _subscription;

  /// Por orden alfabético; `null` mientras llega la primera respuesta.
  List<UserAccount>? get users => _users;
  List<UserAccount>? _users;

  bool get hasError => _hasError;
  bool _hasError = false;

  /// Nadie puede cambiar su propio rol o estado.
  bool isCurrent(UserAccount user) => user.id == _repository.current?.id;

  Future<SaveStatus> setRole(UserAccount user, UserRole role) =>
      _repository.setRole(user.id, role);

  Future<SaveStatus> setActive(UserAccount user, {required bool isActive}) =>
      _repository.setActive(user.id, isActive: isActive);

  void retry() {
    _hasError = false;
    _users = null;
    notifyListeners();
    _subscribe();
  }

  void _subscribe() {
    unawaited(_subscription?.cancel());
    _subscription = _repository.watchUsers().listen(
      (users) {
        _users = [...users]..sort((a, b) => _sortKey(a).compareTo(_sortKey(b)));
        _hasError = false;
        notifyListeners();
      },
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('Error al cargar usuarios: $error\n$stackTrace');
        _hasError = true;
        notifyListeners();
      },
    );
  }

  String _sortKey(UserAccount user) =>
      normalizeForSearch(user.name.isEmpty ? user.email : user.name);

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }
}

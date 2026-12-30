import 'dart:async';

import '../../domain/models/save_result.dart';
import '../../domain/models/user_account.dart';
import 'in_memory_auth_repository.dart';
import 'user_repository.dart';

/// Cuentas en memoria, para desarrollo y pruebas. Usa el correo como ID.
class InMemoryUserRepository extends UserRepository {
  InMemoryUserRepository(this._auth) {
    _auth.addListener(_onAuthChanged);
  }

  final InMemoryAuthRepository _auth;
  final _changes = StreamController<List<UserAccount>>.broadcast();

  final Map<String, UserAccount> _usersByEmail = {
    for (final (email, name, role) in [
      (InMemoryAuthRepository.demoEmail, 'Demo', UserRole.superAdmin),
      (InMemoryAuthRepository.adminEmail, 'Ana Admin', UserRole.admin),
      (InMemoryAuthRepository.neighborEmail, 'Luis Vecino', UserRole.user),
    ])
      email: UserAccount(
        id: email,
        name: name,
        email: email,
        role: role,
        isActive: true,
      ),
  };

  @override
  UserAccount? get current => _usersByEmail[_auth.userEmail];

  @override
  bool get hasError => false;

  @override
  void retry() {}

  @override
  Stream<List<UserAccount>> watchUsers() => Stream.multi((listener) {
    listener.add(_usersByEmail.values.toList());
    final subscription = _changes.stream.listen(listener.add);
    listener.onCancel = subscription.cancel;
  });

  @override
  Future<SaveStatus> setRole(String userId, UserRole role) async =>
      _save(_usersByEmail[userId]!.copyWith(role: role));

  @override
  Future<SaveStatus> setActive(String userId, {required bool isActive}) async =>
      _save(_usersByEmail[userId]!.copyWith(isActive: isActive));

  void _onAuthChanged() {
    final email = _auth.userEmail;
    if (email == null) return notifyListeners();
    final name = _auth.userName ?? '';
    _save(
      _usersByEmail[email]?.copyWith(name: name) ??
          UserAccount(
            id: email,
            name: name,
            email: email,
            role: UserRole.user,
            isActive: true,
          ),
    );
  }

  SaveStatus _save(UserAccount user) {
    _usersByEmail[user.email] = user;
    _changes.add(_usersByEmail.values.toList());
    notifyListeners();
    return SaveStatus.synced;
  }

  @override
  void dispose() {
    _auth.removeListener(_onAuthChanged);
    unawaited(_changes.close());
    super.dispose();
  }
}

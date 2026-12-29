import 'package:flutter/foundation.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../domain/models/auth_failure.dart';

/// Estado de envío de un formulario de cuenta. Cada pantalla crea el suyo.
class AuthFormViewModel extends ChangeNotifier {
  AuthFormViewModel(this._repository);

  final AuthRepository _repository;

  bool get isSubmitting => _isSubmitting;
  bool _isSubmitting = false;

  AuthFailure? get failure => _failure;
  AuthFailure? _failure;

  bool _disposed = false;

  Future<bool> signIn({required String email, required String password}) =>
      _submit(() => _repository.signIn(email: email, password: password));

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) => _submit(
    () => _repository.register(name: name, email: email, password: password),
  );

  void clearFailure() {
    _failure = null;
    notifyListeners();
  }

  Future<bool> updateName(String name) =>
      _submit(() => _repository.updateName(name));

  Future<bool> sendPasswordReset({required String email}) =>
      _submit(() => _repository.sendPasswordReset(email: email));

  /// Devuelve si la operación terminó bien; si no, el motivo queda en [failure].
  Future<bool> _submit(Future<void> Function() action) async {
    if (_isSubmitting) return false;
    _isSubmitting = true;
    _failure = null;
    notifyListeners();

    try {
      await action();
    } on AuthFailure catch (failure) {
      _failure = failure;
    }

    _isSubmitting = false;
    // Al iniciar sesión, el router cierra la pantalla antes de llegar aquí.
    if (!_disposed) notifyListeners();
    return _failure == null;
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

import 'package:flutter/foundation.dart';

/// Sesión del usuario. Notifica cuando se abre, se cierra o cambia el usuario.
///
/// La sesión se conserva al cerrar la app y solo termina con [signOut].
///
/// Las operaciones lanzan un `AuthFailure` cuando no se pueden completar.
abstract class AuthRepository extends ChangeNotifier {
  bool get isSignedIn;

  /// `null` si no hay sesión o la cuenta no tiene nombre.
  String? get userName;

  /// `null` si no hay sesión.
  String? get userEmail;

  Future<void> signIn({required String email, required String password});

  /// Crea la cuenta y deja la sesión iniciada.
  Future<void> register({
    required String name,
    required String email,
    required String password,
  });

  Future<void> updateName(String name);

  /// Envía el correo para cambiar la contraseña. No revela si la cuenta existe.
  Future<void> sendPasswordReset({required String email});

  Future<void> signOut();
}

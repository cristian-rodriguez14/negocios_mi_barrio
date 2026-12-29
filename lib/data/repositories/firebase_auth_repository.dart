import 'dart:async';
import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/models/auth_failure.dart';
import 'auth_repository.dart';

class FirebaseAuthRepository extends AuthRepository {
  FirebaseAuthRepository(this._auth) {
    _subscription = _auth.userChanges().listen((_) => notifyListeners());
  }

  final FirebaseAuth _auth;
  late final StreamSubscription<User?> _subscription;

  @override
  bool get isSignedIn => _auth.currentUser != null;

  @override
  String? get userName => _auth.currentUser?.displayName;

  @override
  String? get userEmail => _auth.currentUser?.email;

  @override
  Future<void> signIn({required String email, required String password}) =>
      _guard(
        () =>
            _auth.signInWithEmailAndPassword(email: email, password: password),
      );

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) => _guard(() async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    try {
      await credential.user?.updateDisplayName(name);
    } on FirebaseAuthException catch (error) {
      // La cuenta ya existe: perder el nombre no debe parecer un registro
      // fallido.
      log('No se guardó el nombre', name: 'auth', error: error);
    }
  });

  @override
  Future<void> updateName(String name) =>
      _guard(() async => _auth.currentUser?.updateDisplayName(name));

  @override
  Future<void> sendPasswordReset({required String email}) => _guard(() async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (error) {
      if (error.code != 'user-not-found') rethrow;
    }
  });

  @override
  Future<void> signOut() => _guard(_auth.signOut);

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } on FirebaseAuthException catch (error, stackTrace) {
      log(error.code, name: 'auth', error: error, stackTrace: stackTrace);
      throw authFailureFromCode(error.code);
    }
  }

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }
}

/// Traduce los códigos de error de Firebase Authentication.
AuthFailure authFailureFromCode(String code) => switch (code) {
  'invalid-credential' ||
  'wrong-password' ||
  'user-not-found' => AuthFailure.invalidCredentials,
  'email-already-in-use' => AuthFailure.emailInUse,
  'invalid-email' => AuthFailure.invalidEmail,
  'weak-password' => AuthFailure.weakPassword,
  'too-many-requests' => AuthFailure.tooManyRequests,
  'network-request-failed' => AuthFailure.network,
  _ => AuthFailure.unknown,
};

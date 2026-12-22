import '../../domain/models/auth_failure.dart';
import 'auth_repository.dart';

/// Cuentas en memoria, para desarrollo y pruebas. Se pierden al cerrar la app.
class InMemoryAuthRepository extends AuthRepository {
  InMemoryAuthRepository({bool isSignedIn = false}) : _isSignedIn = isSignedIn;

  static const demoEmail = 'demo@ejemplo.com';
  static const demoPassword = 'demo1234';

  final Map<String, String> _passwordsByEmail = {demoEmail: demoPassword};
  bool _isSignedIn;

  @override
  bool get isSignedIn => _isSignedIn;

  @override
  Future<void> signIn({required String email, required String password}) async {
    if (_passwordsByEmail[email] != password) {
      throw AuthFailure.invalidCredentials;
    }
    _setSignedIn(true);
  }

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    if (_passwordsByEmail.containsKey(email)) throw AuthFailure.emailInUse;
    _passwordsByEmail[email] = password;
    _setSignedIn(true);
  }

  @override
  Future<void> sendPasswordReset({required String email}) async {}

  @override
  Future<void> signOut() async => _setSignedIn(false);

  void _setSignedIn(bool value) {
    _isSignedIn = value;
    notifyListeners();
  }
}

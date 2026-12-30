import '../../domain/models/auth_failure.dart';
import 'auth_repository.dart';

/// Cuentas en memoria, para desarrollo y pruebas. A diferencia de
/// Firebase, las cuentas y la sesión se pierden al cerrar la app.
class InMemoryAuthRepository extends AuthRepository {
  InMemoryAuthRepository({bool isSignedIn = false}) : _isSignedIn = isSignedIn;

  static const demoEmail = 'demo@ejemplo.com';
  static const adminEmail = 'admin@ejemplo.com';
  static const neighborEmail = 'usuario@ejemplo.com';

  /// La misma para las tres cuentas de ejemplo.
  static const demoPassword = 'demo1234';

  final Map<String, String> _passwordsByEmail = {
    demoEmail: demoPassword,
    adminEmail: demoPassword,
    neighborEmail: demoPassword,
  };
  final Map<String, String> _namesByEmail = {
    demoEmail: 'Demo',
    adminEmail: 'Ana Admin',
    neighborEmail: 'Luis Vecino',
  };
  String _email = demoEmail;
  bool _isSignedIn;

  @override
  bool get isSignedIn => _isSignedIn;

  @override
  String? get userName => _isSignedIn ? _namesByEmail[_email] : null;

  @override
  String? get userEmail => _isSignedIn ? _email : null;

  @override
  Future<void> signIn({required String email, required String password}) async {
    if (_passwordsByEmail[email] != password) {
      throw AuthFailure.invalidCredentials;
    }
    _email = email;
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
    _namesByEmail[email] = name;
    _email = email;
    _setSignedIn(true);
  }

  @override
  Future<void> updateName(String name) async {
    _namesByEmail[_email] = name;
    notifyListeners();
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

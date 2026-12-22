abstract final class Routes {
  static const login = '/iniciar-sesion';
  static const register = '/registro';
  static const forgotPassword = '/recuperar-contrasena';
  static const map = '/mapa';
  static const list = '/lista';

  /// Rutas para quien no ha iniciado sesión.
  static const signedOut = {login, register, forgotPassword};
}

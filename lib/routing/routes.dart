abstract final class Routes {
  static const login = '/iniciar-sesion';
  static const register = '/registro';
  static const forgotPassword = '/recuperar-contrasena';
  static const home = '/inicio';
  static const map = '/mapa';
  static const profile = '/perfil';
  static const addBusiness = '/negocios/nuevo';

  /// Rutas para quien no ha iniciado sesión.
  static const signedOut = {login, register, forgotPassword};
}

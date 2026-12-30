abstract final class Routes {
  static const login = '/iniciar-sesion';
  static const register = '/registro';
  static const forgotPassword = '/recuperar-contrasena';
  static const home = '/inicio';
  static const map = '/mapa';
  static const profile = '/perfil';
  static const admin = '/administrar';
  static const addBusiness = '/negocios/nuevo';
  static const editBusiness = '/negocios/editar';

  /// Aviso para quien inició sesión pero no puede entrar a la app.
  static const accountStatus = '/cuenta';

  /// Rutas para quien no ha iniciado sesión.
  static const signedOut = {login, register, forgotPassword};

  /// Rutas para quien puede gestionar negocios.
  static const adminOnly = {admin, addBusiness, editBusiness};
}

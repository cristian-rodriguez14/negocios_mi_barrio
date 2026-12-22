// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Negocios de mi barrio';

  @override
  String get mapTab => 'Mapa';

  @override
  String get listTab => 'Lista';

  @override
  String get openNow => 'Abierto ahora';

  @override
  String get closedNow => 'Cerrado';

  @override
  String get emptyBusinesses => 'Todavía no hay negocios registrados.';

  @override
  String get loadError => 'No pudimos cargar los negocios.';

  @override
  String get retry => 'Reintentar';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get register => 'Crear cuenta';

  @override
  String get registerTitle => 'Crea tu cuenta';

  @override
  String get registerLink => '¿No tienes cuenta? Regístrate';

  @override
  String get forgotPasswordLink => '¿Olvidaste tu contraseña?';

  @override
  String get forgotPasswordTitle => 'Recupera tu contraseña';

  @override
  String get forgotPasswordHelp =>
      'Escribe tu correo y te enviaremos un enlace para crear una contraseña nueva.';

  @override
  String get sendResetLink => 'Enviar enlace';

  @override
  String get resetEmailSent =>
      'Si hay una cuenta con ese correo, te llegará un enlace. Revisa también el correo no deseado.';

  @override
  String get name => 'Nombre';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get confirmPassword => 'Confirma la contraseña';

  @override
  String get showPassword => 'Mostrar contraseña';

  @override
  String get hidePassword => 'Ocultar contraseña';

  @override
  String get fieldRequired => 'Este campo es obligatorio.';

  @override
  String get emailInvalid => 'Escribe un correo válido.';

  @override
  String passwordTooShort(int count) {
    return 'Usa al menos $count caracteres.';
  }

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden.';

  @override
  String get authInvalidCredentials =>
      'El correo o la contraseña no son correctos.';

  @override
  String get authEmailInUse => 'Ya existe una cuenta con ese correo.';

  @override
  String get authWeakPassword => 'Elige una contraseña más segura.';

  @override
  String get authTooManyRequests =>
      'Demasiados intentos. Espera unos minutos y vuelve a intentarlo.';

  @override
  String get authNetwork =>
      'No hay conexión. Revisa tu internet e inténtalo de nuevo.';

  @override
  String get authUnknown => 'Algo salió mal. Inténtalo de nuevo.';
}

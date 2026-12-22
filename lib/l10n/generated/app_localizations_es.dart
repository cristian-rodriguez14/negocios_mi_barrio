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

  @override
  String get homeTab => 'Inicio';

  @override
  String get greeting => '¡Hola!';

  @override
  String greetingName(String name) {
    return '¡Hola, $name!';
  }

  @override
  String get homeQuestion => '¿Qué buscas hoy en tu barrio?';

  @override
  String get searchHint => 'Buscar por nombre o dirección';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get noResults => 'No encontramos negocios con esa búsqueda.';

  @override
  String get otherBusinesses => 'Otros negocios';

  @override
  String todayHours(String hours) {
    return 'Hoy: $hours';
  }

  @override
  String get allDay => '24 horas';

  @override
  String get closedToday => 'Hoy no abre';

  @override
  String get hoursUnknown => 'Horario sin registrar';

  @override
  String get signOutQuestion => '¿Quieres cerrar sesión?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get categoryRestaurant => 'Restaurantes';

  @override
  String get categoryGroceries => 'Tiendas y panaderías';

  @override
  String get categoryHealth => 'Droguerías y salud';

  @override
  String get categoryHardware => 'Ferreterías';

  @override
  String get categoryBeauty => 'Belleza';

  @override
  String get categoryServices => 'Servicios';

  @override
  String get categoryOther => 'Otros';
}

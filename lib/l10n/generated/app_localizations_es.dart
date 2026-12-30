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

  @override
  String get profileTab => 'Perfil';

  @override
  String get editProfile => 'Editar datos';

  @override
  String get save => 'Guardar';

  @override
  String get profileSaved => 'Guardamos tus datos.';

  @override
  String get noName => 'Sin nombre';

  @override
  String get addBusiness => 'Agregar negocio';

  @override
  String get category => 'Categoría';

  @override
  String get address => 'Dirección';

  @override
  String get pointLabel => 'Punto en el mapa';

  @override
  String get choosePoint => 'Elegir en el mapa';

  @override
  String get changePoint => 'Cambiar punto';

  @override
  String get pointChosen => 'Punto elegido';

  @override
  String get pointRequired => 'Elige dónde queda el negocio.';

  @override
  String get pointHelp => 'Toca el mapa donde queda el negocio.';

  @override
  String get usePoint => 'Usar este punto';

  @override
  String get openingHours => 'Horario';

  @override
  String get openingHoursHelp =>
      'Los días sin turnos aparecerán como cerrados. Si no agregas ninguno, el horario quedará sin registrar.';

  @override
  String get addShift => 'Agregar turno';

  @override
  String get removeShift => 'Quitar turno';

  @override
  String get copyToAllDays => 'Copiar a todos los días';

  @override
  String get opensAt => 'Hora de apertura';

  @override
  String get closesAt => 'Hora de cierre';

  @override
  String get shiftOverlaps => 'Ese turno se cruza con otro del mismo día.';

  @override
  String get saveBusiness => 'Guardar negocio';

  @override
  String get businessSaved => 'Agregamos el negocio.';

  @override
  String get savePending =>
      'Lo guardamos en el teléfono. Se subirá cuando haya conexión.';

  @override
  String get businessPermissionDenied =>
      'Tu cuenta no tiene permiso para guardar negocios.';

  @override
  String get businessSaveError =>
      'No pudimos guardar el negocio. Inténtalo de nuevo.';

  @override
  String get editBusiness => 'Corregir negocio';

  @override
  String get businessUpdated => 'Guardamos los cambios del negocio.';

  @override
  String get adminTab => 'Administrar';

  @override
  String get businessesTab => 'Negocios';

  @override
  String get usersTab => 'Usuarios';

  @override
  String get activeBusinesses => 'Activos';

  @override
  String get deletedBusinesses => 'Eliminados';

  @override
  String get activeUsers => 'Activos';

  @override
  String get inactiveUsers => 'Desactivados';

  @override
  String get searchUsersHint => 'Buscar por nombre o correo';

  @override
  String get nothingToShow => 'No hay nada para mostrar.';

  @override
  String get usersLoadError => 'No pudimos cargar los usuarios.';

  @override
  String actionsFor(String name) {
    return 'Opciones de $name';
  }

  @override
  String get edit => 'Corregir';

  @override
  String get delete => 'Eliminar';

  @override
  String get restore => 'Restaurar';

  @override
  String deleteBusinessQuestion(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get deleteBusinessHelp =>
      'Dejará de verse en la app. Podrás restaurarlo desde Eliminados.';

  @override
  String get businessDeleted => 'Eliminamos el negocio.';

  @override
  String get businessRestored => 'Restauramos el negocio.';

  @override
  String get you => 'Tú';

  @override
  String get role => 'Rol';

  @override
  String get changeRole => 'Cambiar rol';

  @override
  String get roleChanged => 'Cambiamos el rol.';

  @override
  String get roleUser => 'Usuario';

  @override
  String get roleUserHelp => 'Consulta los negocios.';

  @override
  String get roleAdmin => 'Administrador';

  @override
  String get roleAdminHelp => 'Agrega, corrige, elimina y restaura negocios.';

  @override
  String get roleSuperAdmin => 'Super admin';

  @override
  String get roleSuperAdminHelp => 'Además gestiona los usuarios y sus roles.';

  @override
  String get deactivate => 'Desactivar';

  @override
  String get activate => 'Reactivar';

  @override
  String deactivateUserQuestion(String name) {
    return '¿Desactivar a $name?';
  }

  @override
  String get deactivateUserHelp =>
      'No podrá usar la app hasta que reactives su cuenta.';

  @override
  String get userDeactivated => 'Desactivamos la cuenta.';

  @override
  String get userActivated => 'Reactivamos la cuenta.';

  @override
  String get changePermissionDenied =>
      'Tu cuenta no tiene permiso para hacer este cambio.';

  @override
  String get changeError => 'No pudimos guardar el cambio. Inténtalo de nuevo.';

  @override
  String get accountLoading =>
      'Preparando tu cuenta. La primera vez necesitas conexión a internet.';

  @override
  String get accountLoadError => 'No pudimos cargar tu cuenta.';

  @override
  String get accountInactive =>
      'Tu cuenta está desactivada. Pide a un administrador que la reactive.';
}

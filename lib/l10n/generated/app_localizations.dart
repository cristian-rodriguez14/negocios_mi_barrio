import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('es')];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'Negocios de mi barrio'**
  String get appTitle;

  /// No description provided for @mapTab.
  ///
  /// In es, this message translates to:
  /// **'Mapa'**
  String get mapTab;

  /// No description provided for @openNow.
  ///
  /// In es, this message translates to:
  /// **'Abierto ahora'**
  String get openNow;

  /// No description provided for @closedNow.
  ///
  /// In es, this message translates to:
  /// **'Cerrado'**
  String get closedNow;

  /// No description provided for @emptyBusinesses.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay negocios registrados.'**
  String get emptyBusinesses;

  /// No description provided for @loadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar los negocios.'**
  String get loadError;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// No description provided for @signIn.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get signIn;

  /// No description provided for @signOut.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get signOut;

  /// No description provided for @register.
  ///
  /// In es, this message translates to:
  /// **'Crear cuenta'**
  String get register;

  /// No description provided for @registerTitle.
  ///
  /// In es, this message translates to:
  /// **'Crea tu cuenta'**
  String get registerTitle;

  /// No description provided for @registerLink.
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta? Regístrate'**
  String get registerLink;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In es, this message translates to:
  /// **'¿Olvidaste tu contraseña?'**
  String get forgotPasswordLink;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In es, this message translates to:
  /// **'Recupera tu contraseña'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordHelp.
  ///
  /// In es, this message translates to:
  /// **'Escribe tu correo y te enviaremos un enlace para crear una contraseña nueva.'**
  String get forgotPasswordHelp;

  /// No description provided for @sendResetLink.
  ///
  /// In es, this message translates to:
  /// **'Enviar enlace'**
  String get sendResetLink;

  /// No description provided for @resetEmailSent.
  ///
  /// In es, this message translates to:
  /// **'Si hay una cuenta con ese correo, te llegará un enlace. Revisa también el correo no deseado.'**
  String get resetEmailSent;

  /// No description provided for @name.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get name;

  /// No description provided for @email.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get email;

  /// No description provided for @password.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In es, this message translates to:
  /// **'Confirma la contraseña'**
  String get confirmPassword;

  /// No description provided for @showPassword.
  ///
  /// In es, this message translates to:
  /// **'Mostrar contraseña'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In es, this message translates to:
  /// **'Ocultar contraseña'**
  String get hidePassword;

  /// No description provided for @fieldRequired.
  ///
  /// In es, this message translates to:
  /// **'Este campo es obligatorio.'**
  String get fieldRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In es, this message translates to:
  /// **'Escribe un correo válido.'**
  String get emailInvalid;

  /// No description provided for @passwordTooShort.
  ///
  /// In es, this message translates to:
  /// **'Usa al menos {count} caracteres.'**
  String passwordTooShort(int count);

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas no coinciden.'**
  String get passwordsDoNotMatch;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In es, this message translates to:
  /// **'El correo o la contraseña no son correctos.'**
  String get authInvalidCredentials;

  /// No description provided for @authEmailInUse.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una cuenta con ese correo.'**
  String get authEmailInUse;

  /// No description provided for @authWeakPassword.
  ///
  /// In es, this message translates to:
  /// **'Elige una contraseña más segura.'**
  String get authWeakPassword;

  /// No description provided for @authTooManyRequests.
  ///
  /// In es, this message translates to:
  /// **'Demasiados intentos. Espera unos minutos y vuelve a intentarlo.'**
  String get authTooManyRequests;

  /// No description provided for @authNetwork.
  ///
  /// In es, this message translates to:
  /// **'No hay conexión. Revisa tu internet e inténtalo de nuevo.'**
  String get authNetwork;

  /// No description provided for @authUnknown.
  ///
  /// In es, this message translates to:
  /// **'Algo salió mal. Inténtalo de nuevo.'**
  String get authUnknown;

  /// No description provided for @homeTab.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get homeTab;

  /// No description provided for @greeting.
  ///
  /// In es, this message translates to:
  /// **'¡Hola!'**
  String get greeting;

  /// No description provided for @greetingName.
  ///
  /// In es, this message translates to:
  /// **'¡Hola, {name}!'**
  String greetingName(String name);

  /// No description provided for @homeQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Qué buscas hoy en tu barrio?'**
  String get homeQuestion;

  /// No description provided for @searchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre o dirección'**
  String get searchHint;

  /// No description provided for @clearSearch.
  ///
  /// In es, this message translates to:
  /// **'Borrar búsqueda'**
  String get clearSearch;

  /// No description provided for @noResults.
  ///
  /// In es, this message translates to:
  /// **'No encontramos negocios con esa búsqueda.'**
  String get noResults;

  /// No description provided for @otherBusinesses.
  ///
  /// In es, this message translates to:
  /// **'Otros negocios'**
  String get otherBusinesses;

  /// No description provided for @todayHours.
  ///
  /// In es, this message translates to:
  /// **'Hoy: {hours}'**
  String todayHours(String hours);

  /// No description provided for @allDay.
  ///
  /// In es, this message translates to:
  /// **'24 horas'**
  String get allDay;

  /// No description provided for @closedToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy no abre'**
  String get closedToday;

  /// No description provided for @hoursUnknown.
  ///
  /// In es, this message translates to:
  /// **'Horario sin registrar'**
  String get hoursUnknown;

  /// No description provided for @signOutQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Quieres cerrar sesión?'**
  String get signOutQuestion;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @categoryRestaurant.
  ///
  /// In es, this message translates to:
  /// **'Restaurantes'**
  String get categoryRestaurant;

  /// No description provided for @categoryGroceries.
  ///
  /// In es, this message translates to:
  /// **'Tiendas y panaderías'**
  String get categoryGroceries;

  /// No description provided for @categoryHealth.
  ///
  /// In es, this message translates to:
  /// **'Droguerías y salud'**
  String get categoryHealth;

  /// No description provided for @categoryHardware.
  ///
  /// In es, this message translates to:
  /// **'Ferreterías'**
  String get categoryHardware;

  /// No description provided for @categoryBeauty.
  ///
  /// In es, this message translates to:
  /// **'Belleza'**
  String get categoryBeauty;

  /// No description provided for @categoryServices.
  ///
  /// In es, this message translates to:
  /// **'Servicios'**
  String get categoryServices;

  /// No description provided for @categoryOther.
  ///
  /// In es, this message translates to:
  /// **'Otros'**
  String get categoryOther;

  /// No description provided for @profileTab.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get profileTab;

  /// No description provided for @editProfile.
  ///
  /// In es, this message translates to:
  /// **'Editar datos'**
  String get editProfile;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @profileSaved.
  ///
  /// In es, this message translates to:
  /// **'Guardamos tus datos.'**
  String get profileSaved;

  /// No description provided for @noName.
  ///
  /// In es, this message translates to:
  /// **'Sin nombre'**
  String get noName;

  /// No description provided for @addBusiness.
  ///
  /// In es, this message translates to:
  /// **'Agregar negocio'**
  String get addBusiness;

  /// No description provided for @category.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get category;

  /// No description provided for @address.
  ///
  /// In es, this message translates to:
  /// **'Dirección'**
  String get address;

  /// No description provided for @pointLabel.
  ///
  /// In es, this message translates to:
  /// **'Punto en el mapa'**
  String get pointLabel;

  /// No description provided for @choosePoint.
  ///
  /// In es, this message translates to:
  /// **'Elegir en el mapa'**
  String get choosePoint;

  /// No description provided for @changePoint.
  ///
  /// In es, this message translates to:
  /// **'Cambiar punto'**
  String get changePoint;

  /// No description provided for @pointChosen.
  ///
  /// In es, this message translates to:
  /// **'Punto elegido'**
  String get pointChosen;

  /// No description provided for @pointRequired.
  ///
  /// In es, this message translates to:
  /// **'Elige dónde queda el negocio.'**
  String get pointRequired;

  /// No description provided for @pointHelp.
  ///
  /// In es, this message translates to:
  /// **'Toca el mapa donde queda el negocio.'**
  String get pointHelp;

  /// No description provided for @usePoint.
  ///
  /// In es, this message translates to:
  /// **'Usar este punto'**
  String get usePoint;

  /// No description provided for @openingHours.
  ///
  /// In es, this message translates to:
  /// **'Horario'**
  String get openingHours;

  /// No description provided for @openingHoursHelp.
  ///
  /// In es, this message translates to:
  /// **'Los días sin turnos aparecerán como cerrados. Si no agregas ninguno, el horario quedará sin registrar.'**
  String get openingHoursHelp;

  /// No description provided for @addShift.
  ///
  /// In es, this message translates to:
  /// **'Agregar turno'**
  String get addShift;

  /// No description provided for @removeShift.
  ///
  /// In es, this message translates to:
  /// **'Quitar turno'**
  String get removeShift;

  /// No description provided for @copyToAllDays.
  ///
  /// In es, this message translates to:
  /// **'Copiar a todos los días'**
  String get copyToAllDays;

  /// No description provided for @opensAt.
  ///
  /// In es, this message translates to:
  /// **'Hora de apertura'**
  String get opensAt;

  /// No description provided for @closesAt.
  ///
  /// In es, this message translates to:
  /// **'Hora de cierre'**
  String get closesAt;

  /// No description provided for @shiftOverlaps.
  ///
  /// In es, this message translates to:
  /// **'Ese turno se cruza con otro del mismo día.'**
  String get shiftOverlaps;

  /// No description provided for @saveBusiness.
  ///
  /// In es, this message translates to:
  /// **'Guardar negocio'**
  String get saveBusiness;

  /// No description provided for @businessSaved.
  ///
  /// In es, this message translates to:
  /// **'Agregamos el negocio.'**
  String get businessSaved;

  /// No description provided for @savePending.
  ///
  /// In es, this message translates to:
  /// **'Lo guardamos en el teléfono. Se subirá cuando haya conexión.'**
  String get savePending;

  /// No description provided for @businessPermissionDenied.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta no tiene permiso para guardar negocios.'**
  String get businessPermissionDenied;

  /// No description provided for @businessSaveError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos guardar el negocio. Inténtalo de nuevo.'**
  String get businessSaveError;

  /// No description provided for @editBusiness.
  ///
  /// In es, this message translates to:
  /// **'Corregir negocio'**
  String get editBusiness;

  /// No description provided for @businessUpdated.
  ///
  /// In es, this message translates to:
  /// **'Guardamos los cambios del negocio.'**
  String get businessUpdated;

  /// No description provided for @adminTab.
  ///
  /// In es, this message translates to:
  /// **'Administrar'**
  String get adminTab;

  /// No description provided for @businessesTab.
  ///
  /// In es, this message translates to:
  /// **'Negocios'**
  String get businessesTab;

  /// No description provided for @usersTab.
  ///
  /// In es, this message translates to:
  /// **'Usuarios'**
  String get usersTab;

  /// No description provided for @activeBusinesses.
  ///
  /// In es, this message translates to:
  /// **'Activos'**
  String get activeBusinesses;

  /// No description provided for @deletedBusinesses.
  ///
  /// In es, this message translates to:
  /// **'Eliminados'**
  String get deletedBusinesses;

  /// No description provided for @activeUsers.
  ///
  /// In es, this message translates to:
  /// **'Activos'**
  String get activeUsers;

  /// No description provided for @inactiveUsers.
  ///
  /// In es, this message translates to:
  /// **'Desactivados'**
  String get inactiveUsers;

  /// No description provided for @searchUsersHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre o correo'**
  String get searchUsersHint;

  /// No description provided for @nothingToShow.
  ///
  /// In es, this message translates to:
  /// **'No hay nada para mostrar.'**
  String get nothingToShow;

  /// No description provided for @usersLoadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar los usuarios.'**
  String get usersLoadError;

  /// No description provided for @actionsFor.
  ///
  /// In es, this message translates to:
  /// **'Opciones de {name}'**
  String actionsFor(String name);

  /// No description provided for @edit.
  ///
  /// In es, this message translates to:
  /// **'Corregir'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// No description provided for @restore.
  ///
  /// In es, this message translates to:
  /// **'Restaurar'**
  String get restore;

  /// No description provided for @deleteBusinessQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar {name}?'**
  String deleteBusinessQuestion(String name);

  /// No description provided for @deleteBusinessHelp.
  ///
  /// In es, this message translates to:
  /// **'Dejará de verse en la app. Podrás restaurarlo desde Eliminados.'**
  String get deleteBusinessHelp;

  /// No description provided for @businessDeleted.
  ///
  /// In es, this message translates to:
  /// **'Eliminamos el negocio.'**
  String get businessDeleted;

  /// No description provided for @businessRestored.
  ///
  /// In es, this message translates to:
  /// **'Restauramos el negocio.'**
  String get businessRestored;

  /// No description provided for @you.
  ///
  /// In es, this message translates to:
  /// **'Tú'**
  String get you;

  /// No description provided for @role.
  ///
  /// In es, this message translates to:
  /// **'Rol'**
  String get role;

  /// No description provided for @changeRole.
  ///
  /// In es, this message translates to:
  /// **'Cambiar rol'**
  String get changeRole;

  /// No description provided for @roleChanged.
  ///
  /// In es, this message translates to:
  /// **'Cambiamos el rol.'**
  String get roleChanged;

  /// No description provided for @roleUser.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get roleUser;

  /// No description provided for @roleUserHelp.
  ///
  /// In es, this message translates to:
  /// **'Consulta los negocios.'**
  String get roleUserHelp;

  /// No description provided for @roleAdmin.
  ///
  /// In es, this message translates to:
  /// **'Administrador'**
  String get roleAdmin;

  /// No description provided for @roleAdminHelp.
  ///
  /// In es, this message translates to:
  /// **'Agrega, corrige, elimina y restaura negocios.'**
  String get roleAdminHelp;

  /// No description provided for @roleSuperAdmin.
  ///
  /// In es, this message translates to:
  /// **'Super admin'**
  String get roleSuperAdmin;

  /// No description provided for @roleSuperAdminHelp.
  ///
  /// In es, this message translates to:
  /// **'Además gestiona los usuarios y sus roles.'**
  String get roleSuperAdminHelp;

  /// No description provided for @deactivate.
  ///
  /// In es, this message translates to:
  /// **'Desactivar'**
  String get deactivate;

  /// No description provided for @activate.
  ///
  /// In es, this message translates to:
  /// **'Reactivar'**
  String get activate;

  /// No description provided for @deactivateUserQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Desactivar a {name}?'**
  String deactivateUserQuestion(String name);

  /// No description provided for @deactivateUserHelp.
  ///
  /// In es, this message translates to:
  /// **'No podrá usar la app hasta que reactives su cuenta.'**
  String get deactivateUserHelp;

  /// No description provided for @userDeactivated.
  ///
  /// In es, this message translates to:
  /// **'Desactivamos la cuenta.'**
  String get userDeactivated;

  /// No description provided for @userActivated.
  ///
  /// In es, this message translates to:
  /// **'Reactivamos la cuenta.'**
  String get userActivated;

  /// No description provided for @changePermissionDenied.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta no tiene permiso para hacer este cambio.'**
  String get changePermissionDenied;

  /// No description provided for @changeError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos guardar el cambio. Inténtalo de nuevo.'**
  String get changeError;

  /// No description provided for @accountLoading.
  ///
  /// In es, this message translates to:
  /// **'Preparando tu cuenta. La primera vez necesitas conexión a internet.'**
  String get accountLoading;

  /// No description provided for @accountLoadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar tu cuenta.'**
  String get accountLoadError;

  /// No description provided for @accountInactive.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta está desactivada. Pide a un administrador que la reactive.'**
  String get accountInactive;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

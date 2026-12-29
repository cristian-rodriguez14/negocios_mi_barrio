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

  /// No description provided for @businessPending.
  ///
  /// In es, this message translates to:
  /// **'Lo guardamos en el teléfono. Se subirá cuando haya conexión.'**
  String get businessPending;

  /// No description provided for @businessPermissionDenied.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta no tiene permiso para agregar negocios.'**
  String get businessPermissionDenied;

  /// No description provided for @businessSaveError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos guardar el negocio. Inténtalo de nuevo.'**
  String get businessSaveError;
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

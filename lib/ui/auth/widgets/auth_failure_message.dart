import '../../../domain/models/auth_failure.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Texto con el que se explica cada fallo al usuario.
extension AuthFailureMessage on AuthFailure {
  String message(AppLocalizations l10n) => switch (this) {
    AuthFailure.invalidCredentials => l10n.authInvalidCredentials,
    AuthFailure.emailInUse => l10n.authEmailInUse,
    AuthFailure.invalidEmail => l10n.emailInvalid,
    AuthFailure.weakPassword => l10n.authWeakPassword,
    AuthFailure.tooManyRequests => l10n.authTooManyRequests,
    AuthFailure.network => l10n.authNetwork,
    AuthFailure.unknown => l10n.authUnknown,
  };
}

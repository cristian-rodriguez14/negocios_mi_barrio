import '../../../l10n/generated/app_localizations.dart';

const minPasswordLength = 8;

final _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

/// Validaciones de los formularios de cuenta. Devuelven `null` si es válido.
class AuthValidators {
  const AuthValidators(this._l10n);

  final AppLocalizations _l10n;

  String? required(String? value) =>
      (value ?? '').trim().isEmpty ? _l10n.fieldRequired : null;

  String? email(String? value) =>
      required(value) ??
      (_emailPattern.hasMatch(value!.trim()) ? null : _l10n.emailInvalid);

  String? existingPassword(String? value) =>
      (value ?? '').isEmpty ? _l10n.fieldRequired : null;

  String? newPassword(String? value) => (value ?? '').length < minPasswordLength
      ? _l10n.passwordTooShort(minPasswordLength)
      : null;

  String? confirmation(String? value, {required String password}) =>
      value == password ? null : _l10n.passwordsDoNotMatch;
}

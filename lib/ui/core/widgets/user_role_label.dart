import '../../../domain/models/user_account.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Nombre y explicación con los que se muestra cada rol.
extension UserRoleLabel on UserRole {
  String label(AppLocalizations l10n) => switch (this) {
    UserRole.user => l10n.roleUser,
    UserRole.admin => l10n.roleAdmin,
    UserRole.superAdmin => l10n.roleSuperAdmin,
  };

  String description(AppLocalizations l10n) => switch (this) {
    UserRole.user => l10n.roleUserHelp,
    UserRole.admin => l10n.roleAdminHelp,
    UserRole.superAdmin => l10n.roleSuperAdminHelp,
  };
}

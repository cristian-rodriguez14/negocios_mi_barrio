import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Cierra la sesión después de confirmarlo.
class SignOutButton extends StatelessWidget {
  const SignOutButton({super.key});

  Future<void> _confirm(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final auth = context.read<AuthRepository>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.signOutQuestion),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.signOut),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await auth.signOut();
  }

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: AppLocalizations.of(context).signOut,
    icon: const Icon(Icons.logout),
    onPressed: () => _confirm(context),
  );
}

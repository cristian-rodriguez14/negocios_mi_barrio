import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/user_repository.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/widgets/error_view.dart';
import '../../home/widgets/sign_out_button.dart';

/// Lo que ve quien inició sesión pero no puede entrar: su cuenta está
/// cargando, no se pudo cargar o está desactivada.
class AccountStatusScreen extends StatelessWidget {
  const AccountStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final users = context.watch<UserRepository>();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: const [SignOutButton()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: users.hasError
            ? ErrorView(
                message: l10n.accountLoadError,
                retryLabel: l10n.retry,
                onRetry: users.retry,
              )
            : Center(
                child: users.current == null
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 16,
                        children: [
                          const CircularProgressIndicator(),
                          Text(
                            l10n.accountLoading,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      )
                    : Text(l10n.accountInactive, textAlign: TextAlign.center),
              ),
      ),
    );
  }
}

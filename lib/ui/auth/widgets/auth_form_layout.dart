import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../domain/models/auth_failure.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/auth_form_view_model.dart';

/// Diseño común de los formularios de cuenta: título, campos, error y botón.
class AuthFormLayout extends StatelessWidget {
  const AuthFormLayout({
    super.key,
    required this.formKey,
    required this.title,
    required this.submitLabel,
    required this.onSubmit,
    required this.fields,
    this.footer = const [],
  });

  final GlobalKey<FormState> formKey;
  final String title;
  final String submitLabel;

  /// Se llama solo si todos los campos son válidos.
  final VoidCallback onSubmit;
  final List<Widget> fields;
  final List<Widget> footer;

  void _validateAndSubmit() {
    if (formKey.currentState!.validate()) onSubmit();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final viewModel = context.watch<AuthFormViewModel>();
    final failure = viewModel.failure;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: AutofillGroup(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 16,
                    children: [
                      Text(title, style: theme.textTheme.headlineMedium),
                      ...fields,
                      if (failure != null)
                        Semantics(
                          liveRegion: true,
                          child: Text(
                            _messageFor(failure, AppLocalizations.of(context)),
                            style: TextStyle(color: theme.colorScheme.error),
                          ),
                        ),
                      FilledButton(
                        onPressed: viewModel.isSubmitting
                            ? null
                            : _validateAndSubmit,
                        child: viewModel.isSubmitting
                            ? const SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(submitLabel),
                      ),
                      ...footer,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static String _messageFor(AuthFailure failure, AppLocalizations l10n) =>
      switch (failure) {
        AuthFailure.invalidCredentials => l10n.authInvalidCredentials,
        AuthFailure.emailInUse => l10n.authEmailInUse,
        AuthFailure.invalidEmail => l10n.emailInvalid,
        AuthFailure.weakPassword => l10n.authWeakPassword,
        AuthFailure.tooManyRequests => l10n.authTooManyRequests,
        AuthFailure.network => l10n.authNetwork,
        AuthFailure.unknown => l10n.authUnknown,
      };
}

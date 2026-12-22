import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../routing/routes.dart';
import '../view_models/auth_form_view_model.dart';
import 'auth_form_layout.dart';
import 'auth_validators.dart';
import 'email_field.dart';
import 'password_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AuthFormLayout(
      formKey: _formKey,
      title: l10n.signIn,
      submitLabel: l10n.signIn,
      // Al terminar bien, el router lleva a la pantalla principal.
      onSubmit: () => context.read<AuthFormViewModel>().signIn(
        email: _email.text.trim(),
        password: _password.text,
      ),
      fields: [
        EmailField(controller: _email),
        PasswordField(
          controller: _password,
          label: l10n.password,
          validator: AuthValidators(l10n).existingPassword,
          autofillHint: AutofillHints.password,
        ),
      ],
      footer: [
        TextButton(
          onPressed: () => context.push(Routes.forgotPassword),
          child: Text(l10n.forgotPasswordLink),
        ),
        TextButton(
          onPressed: () => context.push(Routes.register),
          child: Text(l10n.registerLink),
        ),
      ],
    );
  }
}

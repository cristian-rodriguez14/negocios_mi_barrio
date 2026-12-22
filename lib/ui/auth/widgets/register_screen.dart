import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../view_models/auth_form_view_model.dart';
import 'auth_form_layout.dart';
import 'auth_validators.dart';
import 'email_field.dart';
import 'password_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final validators = AuthValidators(l10n);

    return AuthFormLayout(
      formKey: _formKey,
      title: l10n.registerTitle,
      submitLabel: l10n.register,
      // Al terminar bien, el router lleva a la pantalla principal.
      onSubmit: () => context.read<AuthFormViewModel>().register(
        name: _name.text.trim(),
        email: _email.text.trim(),
        password: _password.text,
      ),
      fields: [
        TextFormField(
          controller: _name,
          decoration: InputDecoration(labelText: l10n.name),
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          validator: validators.required,
        ),
        EmailField(controller: _email),
        PasswordField(
          controller: _password,
          label: l10n.password,
          validator: validators.newPassword,
          autofillHint: AutofillHints.newPassword,
          textInputAction: TextInputAction.next,
        ),
        PasswordField(
          controller: _confirmation,
          label: l10n.confirmPassword,
          validator: (value) =>
              validators.confirmation(value, password: _password.text),
          autofillHint: AutofillHints.newPassword,
        ),
      ],
    );
  }
}

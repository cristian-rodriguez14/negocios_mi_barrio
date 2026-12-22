import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../view_models/auth_form_view_model.dart';
import 'auth_form_layout.dart';
import 'email_field.dart';

/// Pide el correo al que Firebase envía el enlace para cambiar la contraseña.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final sent = await context.read<AuthFormViewModel>().sendPasswordReset(
      email: _email.text.trim(),
    );
    if (!sent || !mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).resetEmailSent)),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AuthFormLayout(
      formKey: _formKey,
      title: l10n.forgotPasswordTitle,
      submitLabel: l10n.sendResetLink,
      onSubmit: _submit,
      fields: [
        Text(l10n.forgotPasswordHelp),
        EmailField(controller: _email),
      ],
    );
  }
}

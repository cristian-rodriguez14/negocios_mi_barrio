import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';

/// Campo de contraseña con botón para mostrarla u ocultarla.
class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.controller,
    required this.label,
    required this.validator,
    required this.autofillHint,
    this.textInputAction = TextInputAction.done,
  });

  final TextEditingController controller;
  final String label;
  final FormFieldValidator<String> validator;
  final String autofillHint;
  final TextInputAction textInputAction;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return TextFormField(
      controller: widget.controller,
      obscureText: _obscured,
      decoration: InputDecoration(
        labelText: widget.label,
        suffixIcon: IconButton(
          tooltip: _obscured ? l10n.showPassword : l10n.hidePassword,
          icon: Icon(_obscured ? Icons.visibility : Icons.visibility_off),
          onPressed: () => setState(() => _obscured = !_obscured),
        ),
      ),
      textInputAction: widget.textInputAction,
      autofillHints: [widget.autofillHint],
      validator: widget.validator,
    );
  }
}

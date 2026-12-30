import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/view_models/auth_form_view_model.dart';
import '../../auth/widgets/auth_failure_message.dart';
import '../../auth/widgets/auth_validators.dart';
import '../../core/widgets/user_role_label.dart';

/// Datos del usuario. El nombre solo se puede cambiar al activar la edición.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  bool _isEditing = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _startEditing() {
    _name.text = context.read<AuthRepository>().userName ?? '';
    context.read<AuthFormViewModel>().clearFailure();
    setState(() => _isEditing = true);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final saved = await context.read<AuthFormViewModel>().updateName(
      _name.text.trim(),
    );
    if (!saved || !mounted) return;

    setState(() => _isEditing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).profileSaved)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final auth = context.watch<AuthRepository>();
    final viewModel = context.watch<AuthFormViewModel>();
    final failure = viewModel.failure;
    final name = auth.userName ?? '';
    final role = context.watch<UserRepository>().current?.role;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 40,
                child: Icon(Icons.person, size: 40),
              ),
            ),
            if (_isEditing)
              TextFormField(
                controller: _name,
                decoration: InputDecoration(labelText: l10n.name),
                textCapitalization: TextCapitalization.words,
                autofillHints: const [AutofillHints.name],
                validator: AuthValidators(l10n).required,
              )
            else
              ListTile(
                leading: const Icon(Icons.badge_outlined),
                title: Text(l10n.name),
                subtitle: Text(name.isEmpty ? l10n.noName : name),
              ),
            ListTile(
              leading: const Icon(Icons.email_outlined),
              title: Text(l10n.email),
              subtitle: Text(auth.userEmail ?? ''),
            ),
            if (role != null)
              ListTile(
                leading: const Icon(Icons.verified_user_outlined),
                title: Text(l10n.role),
                subtitle: Text(role.label(l10n)),
              ),
            if (_isEditing) ...[
              if (failure != null)
                Semantics(
                  liveRegion: true,
                  child: Text(
                    failure.message(l10n),
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                ),
              FilledButton(
                onPressed: viewModel.isSubmitting ? null : _save,
                child: Text(l10n.save),
              ),
              TextButton(
                onPressed: viewModel.isSubmitting
                    ? null
                    : () => setState(() => _isEditing = false),
                child: Text(l10n.cancel),
              ),
            ] else
              FilledButton.icon(
                onPressed: _startEditing,
                icon: const Icon(Icons.edit),
                label: Text(l10n.editProfile),
              ),
          ],
        ),
      ),
    );
  }
}

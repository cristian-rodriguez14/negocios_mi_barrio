import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../domain/models/user_account.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/widgets/error_view.dart';
import '../../core/widgets/user_role_label.dart';
import '../view_models/users_view_model.dart';
import 'admin_actions.dart';
import 'manage_list.dart';

enum _Action { changeRole, deactivate, activate }

/// Cambia el rol de los usuarios y los desactiva o reactiva.
class ManageUsersView extends StatelessWidget {
  const ManageUsersView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.watch<UsersViewModel>();

    if (viewModel.hasError) {
      return ErrorView(
        message: l10n.usersLoadError,
        retryLabel: l10n.retry,
        onRetry: viewModel.retry,
      );
    }
    final users = viewModel.users;
    if (users == null) return const Center(child: CircularProgressIndicator());

    return ManageList<UserAccount>(
      items: users,
      isActive: (user) => user.isActive,
      searchText: (user) => '${user.name} ${user.email}',
      searchHint: l10n.searchUsersHint,
      activeLabel: l10n.activeUsers,
      inactiveLabel: l10n.inactiveUsers,
      itemBuilder: (context, user) => ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(_name(l10n, user)),
        subtitle: Text('${user.email}\n${user.role.label(l10n)}'),
        isThreeLine: true,
        trailing: viewModel.isCurrent(user)
            ? Text(l10n.you)
            : PopupMenuButton<_Action>(
                tooltip: l10n.actionsFor(_name(l10n, user)),
                onSelected: (action) => _run(context, user, action),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: _Action.changeRole,
                    child: Text(l10n.changeRole),
                  ),
                  if (user.isActive)
                    PopupMenuItem(
                      value: _Action.deactivate,
                      child: Text(l10n.deactivate),
                    )
                  else
                    PopupMenuItem(
                      value: _Action.activate,
                      child: Text(l10n.activate),
                    ),
                ],
              ),
      ),
    );
  }

  String _name(AppLocalizations l10n, UserAccount user) =>
      user.name.isEmpty ? l10n.noName : user.name;

  Future<void> _run(
    BuildContext context,
    UserAccount user,
    _Action action,
  ) async {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.read<UsersViewModel>();

    switch (action) {
      case _Action.changeRole:
        final role = await showDialog<UserRole>(
          context: context,
          builder: (context) => _RoleDialog(current: user.role),
        );
        if (role == null || role == user.role || !context.mounted) return;
        await saveChange(
          context,
          () => viewModel.setRole(user, role),
          savedMessage: l10n.roleChanged,
        );
      case _Action.deactivate:
        final confirmed = await confirmChange(
          context,
          title: l10n.deactivateUserQuestion(_name(l10n, user)),
          message: l10n.deactivateUserHelp,
          confirmLabel: l10n.deactivate,
        );
        if (!confirmed || !context.mounted) return;
        await saveChange(
          context,
          () => viewModel.setActive(user, isActive: false),
          savedMessage: l10n.userDeactivated,
        );
      case _Action.activate:
        await saveChange(
          context,
          () => viewModel.setActive(user, isActive: true),
          savedMessage: l10n.userActivated,
        );
    }
  }
}

/// Explica cada rol. El cambio se guarda solo al confirmarlo.
class _RoleDialog extends StatefulWidget {
  const _RoleDialog({required this.current});

  final UserRole current;

  @override
  State<_RoleDialog> createState() => _RoleDialogState();
}

class _RoleDialogState extends State<_RoleDialog> {
  late UserRole _selected = widget.current;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(l10n.changeRole),
      contentPadding: const EdgeInsets.symmetric(vertical: 16),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final role in UserRole.values)
              ListTile(
                selected: role == _selected,
                leading: Icon(
                  role == _selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                ),
                title: Text(role.label(l10n)),
                subtitle: Text(role.description(l10n)),
                onTap: () => setState(() => _selected = role),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _selected),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

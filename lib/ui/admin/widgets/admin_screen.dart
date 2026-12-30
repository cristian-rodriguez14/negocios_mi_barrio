import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/user_repository.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/users_view_model.dart';
import 'manage_businesses_view.dart';
import 'manage_users_view.dart';

/// Administración: negocios para los administradores y, además, usuarios para
/// los super admins.
class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final canManageUsers =
        context.watch<UserRepository>().current?.canManageUsers ?? false;
    if (!canManageUsers) return const ManageBusinessesView();

    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            tabs: [
              Tab(text: l10n.businessesTab),
              Tab(text: l10n.usersTab),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                const ManageBusinessesView(),
                ChangeNotifierProvider(
                  create: (context) => UsersViewModel(context.read()),
                  child: const ManageUsersView(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/user_repository.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../routing/routes.dart';
import '../../businesses/view_models/businesses_view_model.dart';
import '../../businesses/widgets/map_position.dart';
import 'sign_out_button.dart';

/// Marco común con la barra superior y la navegación inferior.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  static const _profileIndex = 2;
  static const _adminIndex = 3;

  final StatefulNavigationShell navigationShell;

  void _addBusiness(BuildContext context) {
    final businesses = context.read<BusinessesViewModel>().businesses;
    context.push(
      Routes.addBusiness,
      extra: initialMapPosition(businesses ?? const []),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final canManageBusinesses =
        context.watch<UserRepository>().current?.canManageBusinesses ?? false;
    final index = navigationShell.currentIndex;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: const [SignOutButton()],
      ),
      body: navigationShell,
      // Al centro, para no tapar los controles de zoom del mapa.
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: !canManageBusinesses || index == _profileIndex
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _addBusiness(context),
              icon: const Icon(Icons.add),
              label: Text(l10n.addBusiness),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: navigationShell.goBranch,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.homeTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.map_outlined),
            selectedIcon: const Icon(Icons.map),
            label: l10n.mapTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: l10n.profileTab,
          ),
          // Al perder el rol, la pestaña abierta sigue un instante más, hasta
          // que el router lleva al inicio.
          if (canManageBusinesses || index == _adminIndex)
            NavigationDestination(
              icon: const Icon(Icons.admin_panel_settings_outlined),
              selectedIcon: const Icon(Icons.admin_panel_settings),
              label: l10n.adminTab,
            ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../domain/models/business.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../routing/routes.dart';
import '../../businesses/view_models/businesses_view_model.dart';
import '../../businesses/widgets/business_category_style.dart';
import '../../businesses/widgets/businesses_builder.dart';
import 'admin_actions.dart';
import 'manage_list.dart';

enum _Action { edit, delete, restore }

/// Corrige, elimina y restaura negocios.
class ManageBusinessesView extends StatelessWidget {
  const ManageBusinessesView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BusinessesBuilder(
      includeInactive: true,
      builder: (context, businesses) => ManageList<Business>(
        items: businesses,
        isActive: (business) => business.isActive,
        searchText: (business) => '${business.name} ${business.address}',
        searchHint: l10n.searchHint,
        activeLabel: l10n.activeBusinesses,
        inactiveLabel: l10n.deletedBusinesses,
        itemBuilder: (context, business) => ListTile(
          leading: CircleAvatar(child: Icon(business.category.icon)),
          title: Text(business.name),
          subtitle: Text(
            '${business.category.label(l10n)}\n${business.address}',
          ),
          isThreeLine: true,
          trailing: PopupMenuButton<_Action>(
            tooltip: l10n.actionsFor(business.name),
            onSelected: (action) => _run(context, business, action),
            itemBuilder: (context) => [
              PopupMenuItem(value: _Action.edit, child: Text(l10n.edit)),
              if (business.isActive)
                PopupMenuItem(value: _Action.delete, child: Text(l10n.delete))
              else
                PopupMenuItem(
                  value: _Action.restore,
                  child: Text(l10n.restore),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _run(
    BuildContext context,
    Business business,
    _Action action,
  ) async {
    final l10n = AppLocalizations.of(context);
    final viewModel = context.read<BusinessesViewModel>();

    switch (action) {
      case _Action.edit:
        await context.push(Routes.editBusiness, extra: business);
      case _Action.delete:
        final confirmed = await confirmChange(
          context,
          title: l10n.deleteBusinessQuestion(business.name),
          message: l10n.deleteBusinessHelp,
          confirmLabel: l10n.delete,
        );
        if (!confirmed || !context.mounted) return;
        await saveChange(
          context,
          () => viewModel.setActive(business, isActive: false),
          savedMessage: l10n.businessDeleted,
        );
      case _Action.restore:
        await saveChange(
          context,
          () => viewModel.setActive(business, isActive: true),
          savedMessage: l10n.businessRestored,
        );
    }
  }
}

import 'package:flutter/material.dart';

import '../../../domain/models/business_category.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Nombre e ícono con los que se muestra cada categoría.
extension BusinessCategoryStyle on BusinessCategory {
  String label(AppLocalizations l10n) => switch (this) {
    BusinessCategory.restaurant => l10n.categoryRestaurant,
    BusinessCategory.groceries => l10n.categoryGroceries,
    BusinessCategory.health => l10n.categoryHealth,
    BusinessCategory.hardware => l10n.categoryHardware,
    BusinessCategory.beauty => l10n.categoryBeauty,
    BusinessCategory.services => l10n.categoryServices,
    BusinessCategory.other => l10n.categoryOther,
  };

  IconData get icon => switch (this) {
    BusinessCategory.restaurant => Icons.restaurant,
    BusinessCategory.groceries => Icons.local_grocery_store,
    BusinessCategory.health => Icons.local_pharmacy,
    BusinessCategory.hardware => Icons.hardware,
    BusinessCategory.beauty => Icons.content_cut,
    BusinessCategory.services => Icons.build,
    BusinessCategory.other => Icons.storefront,
  };
}

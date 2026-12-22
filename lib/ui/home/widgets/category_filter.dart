import 'package:flutter/material.dart';

import '../../../domain/models/business_category.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../businesses/widgets/business_category_style.dart';

/// Fila de categorías. Sin ninguna elegida se muestran todos los negocios.
class CategoryFilter extends StatelessWidget {
  const CategoryFilter({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final BusinessCategory? selected;
  final ValueChanged<BusinessCategory?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        spacing: 8,
        children: [
          for (final category in BusinessCategory.values)
            ChoiceChip(
              avatar: Icon(category.icon),
              showCheckmark: false,
              label: Text(category.label(l10n)),
              selected: category == selected,
              onSelected: (isSelected) =>
                  onSelected(isSelected ? category : null),
            ),
        ],
      ),
    );
  }
}

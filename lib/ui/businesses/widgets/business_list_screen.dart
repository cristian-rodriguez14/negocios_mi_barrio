import 'package:flutter/material.dart';

import '../../../domain/models/business.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'businesses_builder.dart';

class BusinessListScreen extends StatelessWidget {
  const BusinessListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BusinessesBuilder(
      builder: (context, businesses) => businesses.isEmpty
          ? Center(child: Text(AppLocalizations.of(context).emptyBusinesses))
          : ListView.builder(
              itemCount: businesses.length,
              itemBuilder: (context, index) =>
                  _BusinessTile(business: businesses[index]),
            ),
    );
  }
}

class _BusinessTile extends StatelessWidget {
  const _BusinessTile({required this.business});

  final Business business;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isOpen = business.openingHours.isOpenAt(DateTime.now());

    return ListTile(
      leading: const Icon(Icons.storefront),
      title: Text(business.name),
      subtitle: Text(business.address),
      trailing: Text(isOpen ? l10n.openNow : l10n.closedNow),
    );
  }
}

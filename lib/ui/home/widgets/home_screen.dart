import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../domain/models/business.dart';
import '../../../domain/models/business_category.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../businesses/widgets/business_card.dart';
import '../../businesses/widgets/businesses_builder.dart';
import 'category_filter.dart';

/// Pantalla principal: saludo, buscador, categorías y negocios.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _search = TextEditingController();
  BusinessCategory? _category;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = context.watch<AuthRepository>().userName ?? '';

    return BusinessesBuilder(
      builder: (context, businesses) => ListView(
        // Abajo queda espacio para el botón de agregar.
        padding: const EdgeInsets.only(top: 16, bottom: 88),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: [
          _Padded(
            child: Text(
              name.isEmpty ? l10n.greeting : l10n.greetingName(name),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          _Padded(child: Text(l10n.homeQuestion)),
          _Padded(
            child: SearchBar(
              controller: _search,
              hintText: l10n.searchHint,
              leading: const Icon(Icons.search),
              textInputAction: TextInputAction.search,
              onChanged: (_) => setState(() {}),
              trailing: [
                if (_search.text.isNotEmpty)
                  IconButton(
                    tooltip: l10n.clearSearch,
                    icon: const Icon(Icons.close),
                    onPressed: () => setState(_search.clear),
                  ),
              ],
            ),
          ),
          CategoryFilter(
            selected: _category,
            onSelected: (category) => setState(() => _category = category),
          ),
          ..._results(l10n, businesses),
        ],
      ),
    );
  }

  List<Widget> _results(AppLocalizations l10n, List<Business> businesses) {
    if (businesses.isEmpty) return [_Message(l10n.emptyBusinesses)];

    final now = DateTime.now();
    final matches = businesses
        .where((b) => b.matches(query: _search.text, category: _category))
        .toList();
    if (matches.isEmpty) return [_Message(l10n.noResults)];

    final open = matches.where((b) => b.openingHours.isOpenAt(now)).toList();
    final others = matches.where((b) => !b.openingHours.isOpenAt(now)).toList();

    return [
      for (final (title, section) in [
        (l10n.openNow, open),
        (l10n.otherBusinesses, others),
      ])
        if (section.isNotEmpty) ...[
          _Padded(
            child: Text(
              '$title (${section.length})',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          for (final business in section)
            _Padded(
              child: BusinessCard(business: business, now: now),
            ),
        ],
    ];
  }
}

class _Padded extends StatelessWidget {
  const _Padded({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    child: child,
  );
}

class _Message extends StatelessWidget {
  const _Message(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(32),
    child: Text(text, textAlign: TextAlign.center),
  );
}

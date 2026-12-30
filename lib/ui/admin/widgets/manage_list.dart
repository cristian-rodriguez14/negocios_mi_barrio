import 'package:flutter/material.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../utils/search_text.dart';

/// Lista de gestión con buscador y separación entre activos e inactivos.
class ManageList<T> extends StatefulWidget {
  const ManageList({
    super.key,
    required this.items,
    required this.isActive,
    required this.searchText,
    required this.searchHint,
    required this.activeLabel,
    required this.inactiveLabel,
    required this.itemBuilder,
  });

  final List<T> items;
  final bool Function(T item) isActive;

  /// Texto de cada elemento en el que se busca.
  final String Function(T item) searchText;
  final String searchHint;
  final String activeLabel;
  final String inactiveLabel;
  final Widget Function(BuildContext context, T item) itemBuilder;

  @override
  State<ManageList<T>> createState() => _ManageListState<T>();
}

class _ManageListState<T> extends State<ManageList<T>> {
  String _query = '';
  bool _showActive = true;

  @override
  Widget build(BuildContext context) {
    final query = normalizeForSearch(_query);
    final active = widget.items.where(widget.isActive).toList();
    final inactive = widget.items
        .where((item) => !widget.isActive(item))
        .toList();
    final visible = (_showActive ? active : inactive)
        .where(
          (item) => normalizeForSearch(widget.searchText(item)).contains(query),
        )
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            decoration: InputDecoration(
              hintText: widget.searchHint,
              prefixIcon: const Icon(Icons.search),
            ),
            textInputAction: TextInputAction.search,
            onChanged: (query) => setState(() => _query = query),
          ),
        ),
        SegmentedButton<bool>(
          segments: [
            ButtonSegment(
              value: true,
              label: Text('${widget.activeLabel} (${active.length})'),
            ),
            ButtonSegment(
              value: false,
              label: Text('${widget.inactiveLabel} (${inactive.length})'),
            ),
          ],
          selected: {_showActive},
          onSelectionChanged: (selection) =>
              setState(() => _showActive = selection.single),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: visible.isEmpty
              ? Center(child: Text(AppLocalizations.of(context).nothingToShow))
              : ListView.builder(
                  // Abajo queda espacio para el botón de agregar.
                  padding: const EdgeInsets.only(bottom: 88),
                  itemCount: visible.length,
                  itemBuilder: (context, index) =>
                      widget.itemBuilder(context, visible[index]),
                ),
        ),
      ],
    );
  }
}

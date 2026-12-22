import 'package:flutter/material.dart';

import '../../../domain/models/business.dart';
import '../../../domain/models/opening_hours.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'business_category_style.dart';

/// Resumen de un negocio: categoría, dirección, estado y horario de hoy.
class BusinessCard extends StatelessWidget {
  const BusinessCard({super.key, required this.business, required this.now});

  final Business business;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isOpen = business.openingHours.isOpenAt(now);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            CircleAvatar(child: Icon(business.category.icon)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(business.name, style: theme.textTheme.titleMedium),
                  Text(
                    business.category.label(l10n),
                    style: theme.textTheme.bodySmall,
                  ),
                  Text(business.address),
                  if (!business.openingHours.isUnknown)
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: isOpen ? l10n.openNow : l10n.closedNow,
                            style: TextStyle(
                              color: isOpen ? colors.primary : colors.error,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(text: ' · ${_todayHours(context)}'),
                        ],
                      ),
                    )
                  else
                    Text(l10n.hoursUnknown),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _todayHours(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final shifts = business.openingHours.shiftsOn(now.weekday);
    if (shifts.isEmpty) return l10n.closedToday;
    return l10n.todayHours(
      shifts.map((shift) => _formatShift(context, shift)).join(', '),
    );
  }

  static String _formatShift(BuildContext context, TimeRange shift) {
    if (shift.isAllDay) return AppLocalizations.of(context).allDay;

    String format(int minutes) => TimeOfDay(
      hour: minutes ~/ 60 % 24,
      minute: minutes % 60,
    ).format(context);
    return '${format(shift.open)} – ${format(shift.close)}';
  }
}

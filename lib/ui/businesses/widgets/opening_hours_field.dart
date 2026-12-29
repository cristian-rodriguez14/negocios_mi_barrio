import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/models/opening_hours.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'shift_format.dart';

const _allDay = TimeRange(open: 0, close: 0);

/// Editor del horario semanal: cada día puede tener varios turnos.
class OpeningHoursField extends StatelessWidget {
  const OpeningHoursField({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final OpeningHours value;
  final ValueChanged<OpeningHours> onChanged;

  /// Los días sin turnos se quitan, para que un horario vacío sea desconocido.
  void _setDay(int weekday, List<TimeRange> shifts) => onChanged(
    OpeningHours(
      {...value.shiftsByWeekday, weekday: shifts}
        ..removeWhere((_, shifts) => shifts.isEmpty),
    ),
  );

  void _copyToAllDays(int weekday) => onChanged(
    OpeningHours({
      for (var day = DateTime.monday; day <= DateTime.sunday; day++)
        day: value.shiftsOn(weekday),
    }),
  );

  Future<void> _addShift(BuildContext context, int weekday) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    final open = await showTimePicker(
      context: context,
      helpText: l10n.opensAt,
      initialTime: const TimeOfDay(hour: 8, minute: 0),
    );
    if (open == null || !context.mounted) return;
    final close = await showTimePicker(
      context: context,
      helpText: l10n.closesAt,
      initialTime: const TimeOfDay(hour: 18, minute: 0),
    );
    if (close == null || !context.mounted) return;

    final shift = TimeRange(
      open: open.hour * 60 + open.minute,
      close: close.hour * 60 + close.minute,
    );
    final shifts = value.shiftsOn(weekday);
    if (shifts.any(shift.overlaps)) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.shiftOverlaps)));
      return;
    }
    _setDay(
      weekday,
      [...shifts, shift]..sort((a, b) => a.open.compareTo(b.open)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.openingHours, style: theme.textTheme.titleMedium),
        Text(l10n.openingHoursHelp, style: theme.textTheme.bodySmall),
        for (var day = DateTime.monday; day <= DateTime.sunday; day++)
          _DayRow(
            key: ValueKey(day),
            weekday: day,
            shifts: value.shiftsOn(day),
            onAddShift: () => _addShift(context, day),
            onChanged: (shifts) => _setDay(day, shifts),
            onCopyToAllDays: () => _copyToAllDays(day),
          ),
      ],
    );
  }
}

class _DayRow extends StatelessWidget {
  const _DayRow({
    super.key,
    required this.weekday,
    required this.shifts,
    required this.onAddShift,
    required this.onChanged,
    required this.onCopyToAllDays,
  });

  final int weekday;
  final List<TimeRange> shifts;
  final VoidCallback onAddShift;
  final ValueChanged<List<TimeRange>> onChanged;
  final VoidCallback onCopyToAllDays;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isAllDay = shifts.any((shift) => shift.isAllDay);

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _weekdayName(l10n),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              if (shifts.isNotEmpty)
                TextButton(
                  onPressed: onCopyToAllDays,
                  child: Text(l10n.copyToAllDays),
                ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final shift in shifts)
                InputChip(
                  label: Text(formatShift(context, shift)),
                  deleteButtonTooltipMessage: l10n.removeShift,
                  onDeleted: () => onChanged([
                    for (final other in shifts)
                      if (other != shift) other,
                  ]),
                ),
              if (!isAllDay)
                ActionChip(
                  avatar: const Icon(Icons.add),
                  label: Text(l10n.addShift),
                  onPressed: onAddShift,
                ),
              if (shifts.isEmpty)
                ActionChip(
                  label: Text(l10n.allDay),
                  onPressed: () => onChanged(const [_allDay]),
                ),
            ],
          ),
        ],
      ),
    );
  }

  String _weekdayName(AppLocalizations l10n) {
    // El 1 de enero de 2024 fue lunes.
    final name = DateFormat.EEEE(
      l10n.localeName,
    ).format(DateTime(2024, 1, weekday));
    return toBeginningOfSentenceCase(name);
  }
}

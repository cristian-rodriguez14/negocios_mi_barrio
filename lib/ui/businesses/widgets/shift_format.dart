import 'package:flutter/material.dart';

import '../../../domain/models/opening_hours.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Un turno como texto, por ejemplo "08:00 – 18:00" o "24 horas".
String formatShift(BuildContext context, TimeRange shift) {
  if (shift.isAllDay) return AppLocalizations.of(context).allDay;

  String format(int minutes) =>
      TimeOfDay(hour: minutes ~/ 60 % 24, minute: minutes % 60).format(context);
  return '${format(shift.open)} – ${format(shift.close)}';
}

/// Horario semanal de un negocio.
///
/// La clave es el día según [DateTime.weekday] (1 = lunes, 7 = domingo). Un día
/// sin turnos está cerrado, y un día puede tener varios turnos.
class OpeningHours {
  const OpeningHours(this.shiftsByWeekday);

  final Map<int, List<TimeRange>> shiftsByWeekday;

  bool isOpenAt(DateTime moment) {
    final minute = moment.hour * 60 + moment.minute;
    final yesterday = moment.weekday == DateTime.monday
        ? DateTime.sunday
        : moment.weekday - 1;

    return shiftsOn(moment.weekday).any((s) => s.containsSameDay(minute)) ||
        shiftsOn(yesterday).any((s) => s.containsNextDay(minute));
  }

  /// Si no se registró ningún horario, no se puede afirmar que esté cerrado.
  bool get isUnknown => shiftsByWeekday.isEmpty;

  List<TimeRange> shiftsOn(int weekday) => shiftsByWeekday[weekday] ?? const [];
}

/// Un turno, en minutos desde la medianoche.
///
/// Si [close] no es mayor que [open], el turno termina al día siguiente
/// (por ejemplo, de 18:00 a 02:00).
class TimeRange {
  const TimeRange({required this.open, required this.close});

  final int open;
  final int close;

  /// Si abre y cierra a la misma hora, atiende las 24 horas.
  bool get isAllDay => open == close;

  bool get _crossesMidnight => close <= open;

  /// Si comparte algún minuto con [other], cuando ambos abren el mismo día.
  bool overlaps(TimeRange other) => open < other._end && other.open < _end;

  /// Cierre en minutos desde la medianoche del día en que abre.
  int get _end => _crossesMidnight ? close + 24 * 60 : close;

  /// Si [minute] cae en el turno, dentro del mismo día en que abre.
  bool containsSameDay(int minute) =>
      minute >= open && (_crossesMidnight || minute < close);

  /// Si [minute], ya del día siguiente, todavía cae en el turno.
  bool containsNextDay(int minute) => _crossesMidnight && minute < close;
}

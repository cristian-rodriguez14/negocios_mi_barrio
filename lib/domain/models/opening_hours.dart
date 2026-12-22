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

    return _shiftsOn(moment.weekday).any((s) => s.containsSameDay(minute)) ||
        _shiftsOn(yesterday).any((s) => s.containsNextDay(minute));
  }

  List<TimeRange> _shiftsOn(int weekday) =>
      shiftsByWeekday[weekday] ?? const [];
}

/// Un turno, en minutos desde la medianoche.
///
/// Si [close] no es mayor que [open], el turno termina al día siguiente
/// (por ejemplo, de 18:00 a 02:00).
class TimeRange {
  const TimeRange({required this.open, required this.close});

  final int open;
  final int close;

  bool get _crossesMidnight => close <= open;

  /// Si [minute] cae en el turno, dentro del mismo día en que abre.
  bool containsSameDay(int minute) =>
      minute >= open && (_crossesMidnight || minute < close);

  /// Si [minute], ya del día siguiente, todavía cae en el turno.
  bool containsNextDay(int minute) => _crossesMidnight && minute < close;
}

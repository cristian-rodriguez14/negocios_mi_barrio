import 'package:flutter_test/flutter_test.dart';
import 'package:negocios_mi_barrio/domain/models/opening_hours.dart';

void main() {
  // El 5 de enero de 2026 es lunes.
  DateTime monday(int hour, [int minute = 0]) =>
      DateTime(2026, 1, 5, hour, minute);

  test('incluye la hora de apertura y excluye la de cierre', () {
    const hours = OpeningHours({
      DateTime.monday: [TimeRange(open: 8 * 60, close: 18 * 60)],
    });

    expect(hours.isOpenAt(monday(7, 59)), isFalse);
    expect(hours.isOpenAt(monday(8)), isTrue);
    expect(hours.isOpenAt(monday(17, 59)), isTrue);
    expect(hours.isOpenAt(monday(18)), isFalse);
  });

  test('está cerrado entre dos turnos', () {
    const hours = OpeningHours({
      DateTime.monday: [
        TimeRange(open: 8 * 60, close: 12 * 60),
        TimeRange(open: 14 * 60, close: 18 * 60),
      ],
    });

    expect(hours.isOpenAt(monday(11)), isTrue);
    expect(hours.isOpenAt(monday(13)), isFalse);
    expect(hours.isOpenAt(monday(15)), isTrue);
  });

  test('detecta turnos que se cruzan', () {
    const morning = TimeRange(open: 8 * 60, close: 12 * 60);
    const night = TimeRange(open: 18 * 60, close: 2 * 60);
    const allDay = TimeRange(open: 0, close: 0);

    expect(morning.overlaps(night), isFalse);
    expect(
      morning.overlaps(const TimeRange(open: 12 * 60, close: 14 * 60)),
      isFalse,
    );
    expect(
      morning.overlaps(const TimeRange(open: 11 * 60, close: 14 * 60)),
      isTrue,
    );
    expect(
      night.overlaps(const TimeRange(open: 22 * 60, close: 23 * 60)),
      isTrue,
    );
    expect(allDay.overlaps(morning), isTrue);
  });

  test('un día sin turnos está cerrado', () {
    expect(const OpeningHours({}).isOpenAt(monday(12)), isFalse);
  });

  test('el turno del domingo sigue abierto en la madrugada del lunes', () {
    const hours = OpeningHours({
      DateTime.sunday: [TimeRange(open: 18 * 60, close: 2 * 60)],
    });

    expect(hours.isOpenAt(DateTime(2026, 1, 4, 23)), isTrue);
    expect(hours.isOpenAt(monday(1, 59)), isTrue);
    expect(hours.isOpenAt(monday(2)), isFalse);
    expect(hours.isOpenAt(monday(23)), isFalse);
  });
}

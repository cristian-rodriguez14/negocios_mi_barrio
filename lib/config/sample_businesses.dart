import '../domain/models/business.dart';
import '../domain/models/opening_hours.dart';

/// Negocios ficticios para desarrollar sin conexión a Firebase.
const sampleBusinesses = [
  Business(
    id: 'ejemplo-1',
    name: 'Panadería de ejemplo',
    address: 'Calle 1 # 2-03',
    latitude: 4.5985,
    longitude: -74.0755,
    openingHours: OpeningHours({
      DateTime.monday: [TimeRange(open: 6 * 60, close: 20 * 60)],
      DateTime.tuesday: [TimeRange(open: 6 * 60, close: 20 * 60)],
      DateTime.wednesday: [TimeRange(open: 6 * 60, close: 20 * 60)],
      DateTime.thursday: [TimeRange(open: 6 * 60, close: 20 * 60)],
      DateTime.friday: [TimeRange(open: 6 * 60, close: 20 * 60)],
      DateTime.saturday: [TimeRange(open: 7 * 60, close: 14 * 60)],
    }),
  ),
  Business(
    id: 'ejemplo-2',
    name: 'Ferretería de ejemplo',
    address: 'Carrera 4 # 5-06',
    latitude: 4.5976,
    longitude: -74.0768,
    openingHours: OpeningHours({
      DateTime.monday: [
        TimeRange(open: 8 * 60, close: 12 * 60),
        TimeRange(open: 14 * 60, close: 18 * 60),
      ],
      DateTime.saturday: [TimeRange(open: 8 * 60, close: 13 * 60)],
    }),
  ),
];

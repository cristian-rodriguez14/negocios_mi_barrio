import '../domain/models/business.dart';
import '../domain/models/business_category.dart';
import '../domain/models/opening_hours.dart';

const _dayShift = [TimeRange(open: 7 * 60, close: 20 * 60)];
const _splitShift = [
  TimeRange(open: 8 * 60, close: 12 * 60),
  TimeRange(open: 14 * 60, close: 18 * 60),
];
const _nightShift = [TimeRange(open: 18 * 60, close: 2 * 60)];
const _allDay = [TimeRange(open: 0, close: 0)];

/// Negocios ficticios para desarrollar sin conexión a Firebase.
const sampleBusinesses = [
  Business(
    id: 'ejemplo-1',
    name: 'Panadería de ejemplo',
    category: BusinessCategory.groceries,
    address: 'Calle 1 # 2-03',
    latitude: 4.5985,
    longitude: -74.0755,
    openingHours: OpeningHours({
      DateTime.monday: _dayShift,
      DateTime.tuesday: _dayShift,
      DateTime.wednesday: _dayShift,
      DateTime.thursday: _dayShift,
      DateTime.friday: _dayShift,
      DateTime.saturday: _dayShift,
    }),
  ),
  Business(
    id: 'ejemplo-2',
    name: 'Ferretería de ejemplo',
    category: BusinessCategory.hardware,
    address: 'Carrera 4 # 5-06',
    latitude: 4.5976,
    longitude: -74.0768,
    openingHours: OpeningHours({
      DateTime.monday: _splitShift,
      DateTime.tuesday: _splitShift,
      DateTime.wednesday: _splitShift,
      DateTime.thursday: _splitShift,
      DateTime.friday: _splitShift,
    }),
  ),
  Business(
    id: 'ejemplo-3',
    name: 'Droguería 24 horas de ejemplo',
    category: BusinessCategory.health,
    address: 'Calle 7 # 8-09',
    latitude: 4.5990,
    longitude: -74.0771,
    openingHours: OpeningHours({
      DateTime.monday: _allDay,
      DateTime.tuesday: _allDay,
      DateTime.wednesday: _allDay,
      DateTime.thursday: _allDay,
      DateTime.friday: _allDay,
      DateTime.saturday: _allDay,
      DateTime.sunday: _allDay,
    }),
  ),
  Business(
    id: 'ejemplo-4',
    name: 'Pizzería de ejemplo',
    category: BusinessCategory.restaurant,
    address: 'Carrera 10 # 11-12',
    latitude: 4.5971,
    longitude: -74.0752,
    openingHours: OpeningHours({
      DateTime.thursday: _nightShift,
      DateTime.friday: _nightShift,
      DateTime.saturday: _nightShift,
      DateTime.sunday: _nightShift,
    }),
  ),
  Business(
    id: 'ejemplo-5',
    name: 'Peluquería de ejemplo',
    category: BusinessCategory.beauty,
    address: 'Calle 13 # 14-15',
    latitude: 4.5968,
    longitude: -74.0763,
    openingHours: OpeningHours({}),
  ),
];

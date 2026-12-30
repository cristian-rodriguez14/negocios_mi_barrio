import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/models/business.dart';
import '../../domain/models/business_category.dart';
import '../../domain/models/opening_hours.dart';
import 'record_status.dart';

/// Convierte un documento de la colección `businesses` en un [Business].
///
/// Formato esperado:
/// ```
/// name: string
/// address: string
/// location: geopoint
/// category: string  // opcional, un nombre de BusinessCategory
/// openingHours: { "1": [{ open: 480, close: 1080 }], ... }  // opcional
/// createdBy: string  // UID de quien lo agregó; falta en los de la consola
/// status: string  // active o inactive; si falta, está activo
/// ```
/// Lanza [FormatException] si el documento no cumple el formato.
Business businessFromDocument(String id, Map<String, dynamic> data) {
  return switch (data) {
    {
      'name': final String name,
      'address': final String address,
      'location': final GeoPoint location,
    } =>
      Business(
        id: id,
        name: name,
        category:
            BusinessCategory.values.asNameMap()[data['category']] ??
            BusinessCategory.other,
        address: address,
        latitude: location.latitude,
        longitude: location.longitude,
        openingHours: _openingHours(data['openingHours']),
        isActive: data['status'] != RecordStatus.inactive,
      ),
    _ => throw const FormatException('Faltan name, address o location'),
  };
}

/// Los datos de un negocio que se escriben en el formulario.
Map<String, dynamic> businessToDocument({
  required String name,
  required BusinessCategory category,
  required String address,
  required double latitude,
  required double longitude,
  required OpeningHours openingHours,
}) => {
  'name': name,
  'category': category.name,
  'address': address,
  'location': GeoPoint(latitude, longitude),
  'openingHours': {
    for (final MapEntry(key: day, value: shifts)
        in openingHours.shiftsByWeekday.entries)
      '$day': [
        for (final shift in shifts) {'open': shift.open, 'close': shift.close},
      ],
  },
};

OpeningHours _openingHours(Object? value) => switch (value) {
  null => const OpeningHours({}),
  final Map<Object?, Object?> days => OpeningHours({
    for (final MapEntry(:key, value: shifts) in days.entries)
      _weekday(key): _shifts(shifts),
  }),
  _ => throw const FormatException('openingHours no es un mapa'),
};

int _weekday(Object? key) => switch (int.tryParse('$key')) {
  final int day when day >= DateTime.monday && day <= DateTime.sunday => day,
  _ => throw FormatException('Día no válido: $key'),
};

List<TimeRange> _shifts(Object? value) => switch (value) {
  final List<Object?> shifts => [for (final shift in shifts) _shift(shift)],
  _ => throw const FormatException('Los turnos de un día no son una lista'),
};

TimeRange _shift(Object? value) => switch (value) {
  {'open': final int open, 'close': final int close} => TimeRange(
    open: open,
    close: close,
  ),
  _ => throw const FormatException('Turno sin open o close'),
};

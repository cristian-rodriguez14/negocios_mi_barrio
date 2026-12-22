import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:negocios_mi_barrio/data/models/business_document.dart';

void main() {
  Map<String, dynamic> document({Object? openingHours}) => {
    'name': 'Tienda',
    'address': 'Calle 1',
    'location': const GeoPoint(4.5, -74.1),
    'openingHours': openingHours,
  };

  test('convierte un documento completo', () {
    final business = businessFromDocument(
      'abc',
      document(
        openingHours: {
          '1': [
            {'open': 480, 'close': 1080},
          ],
        },
      ),
    );

    expect(business.id, 'abc');
    expect(business.name, 'Tienda');
    expect(business.address, 'Calle 1');
    expect(business.latitude, 4.5);
    expect(business.longitude, -74.1);
    expect(business.openingHours.isOpenAt(DateTime(2026, 1, 5, 9)), isTrue);
  });

  test('acepta un negocio sin horario', () {
    final business = businessFromDocument('abc', document());

    expect(business.openingHours.shiftsByWeekday, isEmpty);
  });

  test('rechaza documentos mal formados', () {
    expect(
      () => businessFromDocument('abc', {'name': 'Tienda'}),
      throwsFormatException,
    );
    for (final hours in [
      'lunes',
      {'8': <Object?>[]},
      {'1': 'todo el día'},
      {
        '1': [
          {'open': 480},
        ],
      },
    ]) {
      expect(
        () => businessFromDocument('abc', document(openingHours: hours)),
        throwsFormatException,
        reason: '$hours',
      );
    }
  });
}

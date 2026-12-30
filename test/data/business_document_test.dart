import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:negocios_mi_barrio/data/models/business_document.dart';
import 'package:negocios_mi_barrio/domain/models/business_category.dart';
import 'package:negocios_mi_barrio/domain/models/opening_hours.dart';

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

  test('lo que se guarda se vuelve a leer igual', () {
    final data = businessToDocument(
      name: 'Tienda',
      category: BusinessCategory.groceries,
      address: 'Calle 1',
      latitude: 4.5,
      longitude: -74.1,
      openingHours: const OpeningHours({
        DateTime.monday: [TimeRange(open: 480, close: 1080)],
      }),
    );
    final business = businessFromDocument('abc', data);

    expect(business.name, 'Tienda');
    expect(business.category, BusinessCategory.groceries);
    expect(business.address, 'Calle 1');
    expect(business.latitude, 4.5);
    expect(business.longitude, -74.1);
    final shift = business.openingHours.shiftsOn(DateTime.monday).single;
    expect((shift.open, shift.close), (480, 1080));
  });

  test('una categoría ausente o desconocida es "otros"', () {
    BusinessCategory categoryOf(Object? value) => businessFromDocument('abc', {
      ...document(),
      'category': value,
    }).category;

    expect(categoryOf('health'), BusinessCategory.health);
    expect(categoryOf('otra'), BusinessCategory.other);
    expect(categoryOf(null), BusinessCategory.other);
  });

  test('acepta un negocio sin horario', () {
    final business = businessFromDocument('abc', document());

    expect(business.openingHours.shiftsByWeekday, isEmpty);
  });

  test('solo está eliminado si su estado es inactivo', () {
    bool isActive(Object? status) =>
        businessFromDocument('abc', {...document(), 'status': status}).isActive;

    expect(isActive('active'), isTrue);
    expect(isActive(null), isTrue);
    expect(isActive('inactive'), isFalse);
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

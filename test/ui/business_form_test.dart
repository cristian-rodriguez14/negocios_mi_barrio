import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart'
    show GoogleMapsFlutterPlatform;
import 'package:negocios_mi_barrio/app.dart';
import 'package:negocios_mi_barrio/config/dependencies.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_auth_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_business_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_user_repository.dart';
import 'package:negocios_mi_barrio/domain/models/business.dart';
import 'package:negocios_mi_barrio/domain/models/business_category.dart';
import 'package:negocios_mi_barrio/domain/models/opening_hours.dart';
import 'package:negocios_mi_barrio/domain/models/save_result.dart';
import 'package:negocios_mi_barrio/ui/businesses/widgets/business_card.dart';
import 'package:provider/provider.dart';

import '../helpers/fake_google_maps.dart';

void main() {
  setUp(() => GoogleMapsFlutterPlatform.instance = FakeGoogleMaps());

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> openForm(
    WidgetTester tester,
    InMemoryBusinessRepository repository,
  ) async {
    final auth = InMemoryAuthRepository(isSignedIn: true);
    await tester.pumpWidget(
      MultiProvider(
        providers: providersFor(
          auth: auth,
          businesses: repository,
          users: InMemoryUserRepository(auth),
        ),
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tap(tester, find.text('Agregar negocio'));
  }

  Future<void> fillRequired(WidgetTester tester) async {
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nombre'),
      ' Café Luna ',
    );
    await tap(tester, find.byType(DropdownButtonFormField<BusinessCategory>));
    await tester.tap(find.text('Restaurantes').last);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Dirección'),
      'Calle 9 # 1-10',
    );
    await tap(tester, find.text('Elegir en el mapa'));
    tester.widget<GoogleMap>(find.byType(GoogleMap)).onTap!(
      const LatLng(4.6, -74.08),
    );
    await tester.pumpAndSettle();
    await tap(tester, find.text('Usar este punto'));
  }

  final save = find.text('Guardar negocio');

  testWidgets('no guarda si faltan datos obligatorios', (tester) async {
    final repository = InMemoryBusinessRepository(const []);
    await openForm(tester, repository);

    await tap(tester, save);

    expect(find.text('Este campo es obligatorio.'), findsNWidgets(3));
    expect(find.text('Elige dónde queda el negocio.'), findsOneWidget);
    expect(await _saved(tester, repository), isEmpty);
  });

  testWidgets('guarda el negocio con su punto y horario, y lo muestra', (
    tester,
  ) async {
    final repository = InMemoryBusinessRepository(const []);
    await openForm(tester, repository);
    await fillRequired(tester);

    // Acepta las horas sugeridas: 08:00 a 18:00.
    await tap(tester, find.text('Agregar turno').first);
    await tap(tester, find.text('ACEPTAR'));
    await tap(tester, find.text('ACEPTAR'));
    await tap(tester, find.text('Copiar a todos los días'));
    // El domingo queda cerrado.
    await tap(tester, find.byTooltip('Quitar turno').last);
    await tap(tester, save);

    final business = (await _saved(tester, repository)).single;
    expect(business.name, 'Café Luna');
    expect(business.category, BusinessCategory.restaurant);
    expect(business.address, 'Calle 9 # 1-10');
    expect((business.latitude, business.longitude), (4.6, -74.08));
    final days = business.openingHours.shiftsByWeekday;
    expect(days.keys, [1, 2, 3, 4, 5, 6]);
    expect(
      days.values.map((s) => (s.single.open, s.single.close)),
      everyElement((480, 1080)),
    );

    expect(find.text('Agregamos el negocio.'), findsOneWidget);
    expect(find.widgetWithText(BusinessCard, 'Café Luna'), findsOneWidget);
  });

  testWidgets('rechaza un turno que se cruza con otro', (tester) async {
    await openForm(tester, InMemoryBusinessRepository(const []));

    for (var i = 0; i < 2; i++) {
      await tap(tester, find.text('Agregar turno').first);
      await tap(tester, find.text('ACEPTAR'));
      await tap(tester, find.text('ACEPTAR'));
    }

    expect(
      find.text('Ese turno se cruza con otro del mismo día.'),
      findsOneWidget,
    );
    expect(find.byType(InputChip), findsOneWidget);
  });

  testWidgets('sin permiso avisa y conserva lo escrito', (tester) async {
    await openForm(
      tester,
      _StubSaveRepository(() => throw SaveFailure.permissionDenied),
    );
    await fillRequired(tester);
    await tap(tester, save);

    expect(
      find.text('Tu cuenta no tiene permiso para guardar negocios.'),
      findsOneWidget,
    );
    expect(find.text('Calle 9 # 1-10'), findsOneWidget);
  });

  testWidgets('sin conexión avisa que se subirá después', (tester) async {
    await openForm(tester, _StubSaveRepository(() => SaveStatus.pending));
    await fillRequired(tester);
    await tap(tester, save);

    expect(find.textContaining('Se subirá cuando haya'), findsOneWidget);
    expect(save, findsNothing);
  });
}

/// `runAsync` porque cancelar un stream no termina con el reloj simulado.
Future<List<Business>> _saved(
  WidgetTester tester,
  InMemoryBusinessRepository repository,
) async => (await tester.runAsync(() => repository.watchBusinesses().first))!;

class _StubSaveRepository extends InMemoryBusinessRepository {
  _StubSaveRepository(this._save) : super(const <Business>[]);

  final SaveStatus Function() _save;

  @override
  Future<SaveStatus> addBusiness({
    required String name,
    required BusinessCategory category,
    required String address,
    required double latitude,
    required double longitude,
    required OpeningHours openingHours,
  }) async => _save();
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';
import 'package:negocios_mi_barrio/app.dart';
import 'package:negocios_mi_barrio/config/dependencies.dart';
import 'package:negocios_mi_barrio/config/sample_businesses.dart';
import 'package:negocios_mi_barrio/data/repositories/business_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_auth_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_business_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_user_repository.dart';
import 'package:negocios_mi_barrio/domain/models/business.dart';
import 'package:negocios_mi_barrio/ui/businesses/widgets/business_card.dart';
import 'package:provider/provider.dart';

import '../helpers/fake_google_maps.dart';

void main() {
  late FakeGoogleMaps maps;

  setUp(() => GoogleMapsFlutterPlatform.instance = maps = FakeGoogleMaps());

  Future<void> pumpApp(
    WidgetTester tester,
    BusinessRepository repository,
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
  }

  Finder card(String name) => find.widgetWithText(BusinessCard, name);

  testWidgets('con la sesión guardada abre en el inicio y muestra el mapa', (
    tester,
  ) async {
    await pumpApp(tester, InMemoryBusinessRepository(sampleBusinesses));
    expect(find.byType(SearchBar), findsOneWidget);

    await tester.tap(find.text('Mapa'));
    await tester.pumpAndSettle();

    expect(
      maps.markers.map((marker) => marker.infoWindow.title),
      sampleBusinesses.map((business) => business.name),
    );
  });

  testWidgets('busca sin importar tildes y permite borrar', (tester) async {
    await pumpApp(tester, InMemoryBusinessRepository(sampleBusinesses));

    await tester.enterText(find.byType(SearchBar), 'DROGUERIA');
    await tester.pumpAndSettle();
    expect(find.byType(BusinessCard), findsOneWidget);
    expect(card('Droguería 24 horas de ejemplo'), findsOneWidget);
    expect(find.text('Abierto ahora (1)'), findsOneWidget);
    expect(find.textContaining('Hoy: 24 horas'), findsOneWidget);

    await tester.enterText(find.byType(SearchBar), 'zapatos');
    await tester.pumpAndSettle();
    expect(
      find.text('No encontramos negocios con esa búsqueda.'),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Borrar búsqueda'));
    await tester.pumpAndSettle();
    expect(find.byType(BusinessCard), findsAtLeast(2));
  });

  testWidgets('filtra por categoría y la quita al tocarla otra vez', (
    tester,
  ) async {
    await pumpApp(tester, InMemoryBusinessRepository(sampleBusinesses));
    final chip = find.widgetWithText(ChoiceChip, 'Belleza');
    await tester.ensureVisible(chip);

    await tester.tap(chip);
    await tester.pumpAndSettle();
    expect(find.byType(BusinessCard), findsOneWidget);
    expect(card('Peluquería de ejemplo'), findsOneWidget);
    expect(find.text('Horario sin registrar'), findsOneWidget);

    await tester.tap(chip);
    await tester.pumpAndSettle();
    expect(find.byType(BusinessCard), findsAtLeast(2));
  });

  testWidgets('avisa cuando no hay negocios', (tester) async {
    await pumpApp(tester, InMemoryBusinessRepository(const []));
    expect(find.text('Todavía no hay negocios registrados.'), findsOneWidget);
  });

  testWidgets('permite reintentar después de un error', (tester) async {
    await pumpApp(tester, _FailsOnceRepository());
    expect(find.text('No pudimos cargar los negocios.'), findsOneWidget);

    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();

    expect(find.text('No pudimos cargar los negocios.'), findsNothing);
    expect(find.byType(BusinessCard), findsAtLeast(2));
  });
}

class _FailsOnceRepository extends InMemoryBusinessRepository {
  _FailsOnceRepository() : super(sampleBusinesses);

  bool _failed = false;

  @override
  Stream<List<Business>> watchBusinesses() {
    if (_failed) return super.watchBusinesses();
    _failed = true;
    return Stream.error(Exception('sin conexión'));
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';
import 'package:negocios_mi_barrio/app.dart';
import 'package:negocios_mi_barrio/config/dependencies.dart';
import 'package:negocios_mi_barrio/config/sample_businesses.dart';
import 'package:negocios_mi_barrio/data/repositories/business_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_auth_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_business_repository.dart';
import 'package:negocios_mi_barrio/domain/models/business.dart';
import 'package:provider/provider.dart';

import '../helpers/fake_google_maps.dart';

void main() {
  late FakeGoogleMaps maps;

  setUp(() => GoogleMapsFlutterPlatform.instance = maps = FakeGoogleMaps());

  Future<void> pumpApp(
    WidgetTester tester,
    BusinessRepository repository,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: providersFor(
          auth: InMemoryAuthRepository(isSignedIn: true),
          businesses: repository,
        ),
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('muestra los negocios en el mapa y en la lista', (tester) async {
    await pumpApp(tester, const InMemoryBusinessRepository(sampleBusinesses));

    expect(
      maps.markers.map((marker) => marker.infoWindow.title),
      sampleBusinesses.map((business) => business.name),
    );

    await tester.tap(find.text('Lista'));
    await tester.pumpAndSettle();

    for (final business in sampleBusinesses) {
      expect(find.text(business.name), findsOneWidget);
    }
  });

  testWidgets('avisa cuando no hay negocios', (tester) async {
    await pumpApp(tester, const InMemoryBusinessRepository([]));
    await tester.tap(find.text('Lista'));
    await tester.pumpAndSettle();

    expect(find.text('Todavía no hay negocios registrados.'), findsOneWidget);
  });

  testWidgets('permite reintentar después de un error', (tester) async {
    await pumpApp(tester, _FailsOnceRepository());
    expect(find.text('No pudimos cargar los negocios.'), findsOneWidget);

    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();

    expect(find.text('No pudimos cargar los negocios.'), findsNothing);
    expect(maps.markers, hasLength(sampleBusinesses.length));
  });
}

class _FailsOnceRepository implements BusinessRepository {
  bool _failed = false;

  @override
  Stream<List<Business>> watchBusinesses() {
    if (_failed) return Stream.value(sampleBusinesses);
    _failed = true;
    return Stream.error(Exception('sin conexión'));
  }
}

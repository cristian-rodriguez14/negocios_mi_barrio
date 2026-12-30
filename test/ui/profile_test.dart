import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';
import 'package:negocios_mi_barrio/app.dart';
import 'package:negocios_mi_barrio/config/dependencies.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_auth_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_business_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_user_repository.dart';
import 'package:negocios_mi_barrio/domain/models/auth_failure.dart';
import 'package:provider/provider.dart';

import '../helpers/fake_google_maps.dart';

void main() {
  setUp(() => GoogleMapsFlutterPlatform.instance = FakeGoogleMaps());

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  Future<void> openProfile(
    WidgetTester tester,
    InMemoryAuthRepository auth,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: providersFor(
          auth: auth,
          businesses: InMemoryBusinessRepository(const []),
          users: InMemoryUserRepository(auth),
        ),
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tap(tester, 'Perfil');
  }

  testWidgets('muestra los datos y permite editar el nombre', (tester) async {
    await openProfile(tester, InMemoryAuthRepository(isSignedIn: true));
    expect(find.text('Demo'), findsOneWidget);
    expect(find.text(InMemoryAuthRepository.demoEmail), findsOneWidget);
    expect(find.text('Super admin'), findsOneWidget);
    expect(find.byType(TextFormField), findsNothing);
    expect(find.text('Agregar negocio'), findsNothing);

    await tap(tester, 'Editar datos');
    await tester.enterText(find.byType(TextFormField), ' ');
    await tap(tester, 'Guardar');
    expect(find.text('Este campo es obligatorio.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'Ana');
    await tap(tester, 'Guardar');
    expect(find.byType(TextFormField), findsNothing);
    expect(find.text('Ana'), findsOneWidget);

    await tap(tester, 'Inicio');
    expect(find.text('¡Hola, Ana!'), findsOneWidget);
  });

  testWidgets('cancelar descarta el cambio', (tester) async {
    await openProfile(tester, InMemoryAuthRepository(isSignedIn: true));

    await tap(tester, 'Editar datos');
    await tester.enterText(find.byType(TextFormField), 'Ana');
    await tap(tester, 'Cancelar');

    expect(find.text('Demo'), findsOneWidget);
  });

  testWidgets('si falla, avisa y sigue en edición', (tester) async {
    await openProfile(tester, _OfflineAuthRepository());

    await tap(tester, 'Editar datos');
    await tap(tester, 'Guardar');

    expect(find.textContaining('No hay conexión.'), findsOneWidget);
    expect(find.byType(TextFormField), findsOneWidget);
  });
}

class _OfflineAuthRepository extends InMemoryAuthRepository {
  _OfflineAuthRepository() : super(isSignedIn: true);

  @override
  Future<void> updateName(String name) async => throw AuthFailure.network;
}

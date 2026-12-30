import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';
import 'package:negocios_mi_barrio/app.dart';
import 'package:negocios_mi_barrio/config/dependencies.dart';
import 'package:negocios_mi_barrio/config/sample_businesses.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_auth_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_business_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_user_repository.dart';
import 'package:negocios_mi_barrio/domain/models/save_result.dart';
import 'package:negocios_mi_barrio/domain/models/user_account.dart';
import 'package:negocios_mi_barrio/ui/businesses/widgets/business_card.dart';
import 'package:provider/provider.dart';

import '../helpers/fake_google_maps.dart';

const _bakery = 'Panadería de ejemplo';

void main() {
  late InMemoryAuthRepository auth;
  late _TestUserRepository users;

  setUp(() {
    GoogleMapsFlutterPlatform.instance = FakeGoogleMaps();
    auth = InMemoryAuthRepository();
    users = _TestUserRepository(auth);
  });

  Future<void> pumpAs(WidgetTester tester, String email) async {
    await auth.signIn(
      email: email,
      password: InMemoryAuthRepository.demoPassword,
    );
    await tester.pumpWidget(
      MultiProvider(
        providers: providersFor(
          auth: auth,
          businesses: InMemoryBusinessRepository(sampleBusinesses),
          users: users,
        ),
        child: const App(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> choose(WidgetTester tester, String item, String action) async {
    await tap(tester, find.byTooltip('Opciones de $item'));
    await tap(tester, find.text(action));
  }

  Future<UserAccount> stored(WidgetTester tester, String email) async {
    final all = await tester.runAsync(() => users.watchUsers().first);
    return all!.singleWhere((user) => user.email == email);
  }

  testWidgets('un usuario solo consulta', (tester) async {
    await pumpAs(tester, InMemoryAuthRepository.neighborEmail);

    expect(find.byType(BusinessCard), findsAtLeast(1));
    expect(find.text('Administrar'), findsNothing);
    expect(find.text('Agregar negocio'), findsNothing);
  });

  testWidgets('un administrador gestiona negocios, pero no usuarios', (
    tester,
  ) async {
    await pumpAs(tester, InMemoryAuthRepository.adminEmail);
    await tap(tester, find.text('Administrar'));

    expect(find.text(_bakery), findsOneWidget);
    expect(find.text('Usuarios'), findsNothing);
  });

  testWidgets('corrige un negocio y conserva los demás datos', (tester) async {
    await pumpAs(tester, InMemoryAuthRepository.adminEmail);
    await tap(tester, find.text('Administrar'));
    await choose(tester, _bakery, 'Corregir');

    expect(find.text('Corregir negocio'), findsOneWidget);
    expect(find.text('Calle 1 # 2-03'), findsOneWidget);
    expect(find.text('Punto elegido'), findsOneWidget);
    expect(find.byType(InputChip, skipOffstage: false), findsNWidgets(6));

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nombre'),
      'Panadería Sol',
    );
    await tester.pumpAndSettle();
    await tap(tester, find.text('Guardar negocio'));

    expect(find.text('Guardamos los cambios del negocio.'), findsOneWidget);
    expect(find.text('Panadería Sol'), findsOneWidget);
    expect(find.text(_bakery), findsNothing);
    expect(find.textContaining('Calle 1 # 2-03'), findsOneWidget);
  });

  testWidgets('elimina un negocio de la vista de todos y lo restaura', (
    tester,
  ) async {
    await pumpAs(tester, InMemoryAuthRepository.adminEmail);
    await tap(tester, find.text('Administrar'));

    await choose(tester, _bakery, 'Eliminar');
    await tap(tester, find.text('Cancelar'));
    expect(find.text('Activos (5)'), findsOneWidget);

    await choose(tester, _bakery, 'Eliminar');
    await tap(tester, find.widgetWithText(FilledButton, 'Eliminar'));
    expect(find.text('Activos (4)'), findsOneWidget);
    expect(find.text(_bakery), findsNothing);

    await tap(tester, find.text('Inicio'));
    await tester.enterText(find.byType(SearchBar), _bakery);
    await tester.pumpAndSettle();
    expect(find.byType(BusinessCard), findsNothing);

    await tap(tester, find.text('Administrar'));
    await tap(tester, find.text('Eliminados (1)'));
    await choose(tester, _bakery, 'Restaurar');
    expect(find.text('Eliminados (0)'), findsOneWidget);

    await tap(tester, find.text('Inicio'));
    expect(find.widgetWithText(BusinessCard, _bakery), findsOneWidget);
  });

  testWidgets('un super admin cambia roles, menos el suyo', (tester) async {
    await pumpAs(tester, InMemoryAuthRepository.demoEmail);
    await tap(tester, find.text('Administrar'));
    await tap(tester, find.text('Usuarios'));

    expect(find.text('Tú'), findsOneWidget);
    expect(find.byTooltip('Opciones de Demo'), findsNothing);

    await choose(tester, 'Luis Vecino', 'Cambiar rol');
    await tap(tester, find.widgetWithText(ListTile, 'Administrador').last);
    await tap(tester, find.text('Guardar'));

    expect(find.text('Cambiamos el rol.'), findsOneWidget);
    expect(
      (await stored(tester, InMemoryAuthRepository.neighborEmail)).role,
      UserRole.admin,
    );
  });

  testWidgets('desactiva y reactiva una cuenta', (tester) async {
    await pumpAs(tester, InMemoryAuthRepository.demoEmail);
    await tap(tester, find.text('Administrar'));
    await tap(tester, find.text('Usuarios'));

    await choose(tester, 'Luis Vecino', 'Desactivar');
    await tap(tester, find.widgetWithText(FilledButton, 'Desactivar'));
    expect(find.text('Luis Vecino'), findsNothing);

    await tap(tester, find.text('Desactivados (1)'));
    await choose(tester, 'Luis Vecino', 'Reactivar');
    expect(
      (await stored(tester, InMemoryAuthRepository.neighborEmail)).isActive,
      isTrue,
    );
  });

  testWidgets('avisa si el servidor rechaza el cambio', (tester) async {
    await pumpAs(tester, InMemoryAuthRepository.demoEmail);
    users.rejectChanges = true;
    await tap(tester, find.text('Administrar'));
    await tap(tester, find.text('Usuarios'));
    await choose(tester, 'Luis Vecino', 'Desactivar');
    await tap(tester, find.widgetWithText(FilledButton, 'Desactivar'));

    expect(
      find.text('Tu cuenta no tiene permiso para hacer este cambio.'),
      findsOneWidget,
    );
    expect(find.text('Luis Vecino'), findsOneWidget);
  });

  testWidgets('al perder el rol sale de la administración', (tester) async {
    await pumpAs(tester, InMemoryAuthRepository.adminEmail);
    await tap(tester, find.text('Administrar'));

    await users.setRole(InMemoryAuthRepository.adminEmail, UserRole.user);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Administrar'), findsNothing);
    expect(find.byType(SearchBar), findsOneWidget);
  });

  testWidgets('una cuenta desactivada no entra y puede cerrar sesión', (
    tester,
  ) async {
    await pumpAs(tester, InMemoryAuthRepository.neighborEmail);

    await users.setActive(
      InMemoryAuthRepository.neighborEmail,
      isActive: false,
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Tu cuenta está desactivada'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    await tap(tester, find.byTooltip('Cerrar sesión'));
    await tap(tester, find.widgetWithText(FilledButton, 'Cerrar sesión'));
    expect(find.widgetWithText(FilledButton, 'Iniciar sesión'), findsOneWidget);
  });

  testWidgets('espera a que cargue la cuenta y permite reintentar', (
    tester,
  ) async {
    users.isLoading = true;
    await pumpAs(tester, InMemoryAuthRepository.neighborEmail);
    expect(find.textContaining('Preparando tu cuenta'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    users.failLoading();
    await tester.pumpAndSettle();
    expect(find.text('No pudimos cargar tu cuenta.'), findsOneWidget);

    await tap(tester, find.text('Reintentar'));
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}

class _TestUserRepository extends InMemoryUserRepository {
  _TestUserRepository(super.auth);

  bool isLoading = false;
  bool rejectChanges = false;
  bool _hasError = false;

  @override
  UserAccount? get current => isLoading ? null : super.current;

  @override
  bool get hasError => _hasError;

  void failLoading() {
    _hasError = true;
    notifyListeners();
  }

  @override
  void retry() {
    _hasError = isLoading = false;
    notifyListeners();
  }

  @override
  Future<SaveStatus> setActive(String userId, {required bool isActive}) =>
      rejectChanges
      ? Future.error(SaveFailure.permissionDenied)
      : super.setActive(userId, isActive: isActive);
}

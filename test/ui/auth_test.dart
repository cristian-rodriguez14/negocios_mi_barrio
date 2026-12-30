import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';
import 'package:negocios_mi_barrio/app.dart';
import 'package:negocios_mi_barrio/config/dependencies.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_auth_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_business_repository.dart';
import 'package:negocios_mi_barrio/data/repositories/in_memory_user_repository.dart';
import 'package:provider/provider.dart';

import '../helpers/fake_google_maps.dart';

void main() {
  late _RecordingAuthRepository auth;

  setUp(() {
    GoogleMapsFlutterPlatform.instance = FakeGoogleMaps();
    auth = _RecordingAuthRepository();
  });

  Future<void> pumpApp(WidgetTester tester) async {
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
  }

  Future<void> fill(WidgetTester tester, String label, String text) =>
      tester.enterText(find.widgetWithText(TextFormField, label), text);

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Finder submit(String label) => find.widgetWithText(FilledButton, label);

  final home = find.byType(NavigationBar);

  testWidgets('inicia sesión, entra al inicio y puede cerrar sesión', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(home, findsNothing);

    await fill(
      tester,
      'Correo electrónico',
      ' ${InMemoryAuthRepository.demoEmail} ',
    );
    await fill(tester, 'Contraseña', InMemoryAuthRepository.demoPassword);
    await tap(tester, submit('Iniciar sesión'));
    expect(home, findsOneWidget);

    expect(find.text('¡Hola, Demo!'), findsOneWidget);

    await tap(tester, find.byTooltip('Cerrar sesión'));
    await tap(tester, find.text('Cancelar'));
    expect(home, findsOneWidget);

    await tap(tester, find.byTooltip('Cerrar sesión'));
    await tap(tester, submit('Cerrar sesión'));
    expect(home, findsNothing);
    expect(submit('Iniciar sesión'), findsOneWidget);
  });

  testWidgets('avisa si las credenciales no son correctas', (tester) async {
    await pumpApp(tester);

    await fill(tester, 'Correo electrónico', InMemoryAuthRepository.demoEmail);
    await fill(tester, 'Contraseña', 'incorrecta');
    await tap(tester, submit('Iniciar sesión'));

    expect(
      find.text('El correo o la contraseña no son correctos.'),
      findsOneWidget,
    );
    expect(home, findsNothing);
  });

  testWidgets('el registro valida los campos y crea la cuenta', (tester) async {
    await pumpApp(tester);
    await tap(tester, find.text('¿No tienes cuenta? Regístrate'));

    await fill(tester, 'Correo electrónico', 'sin-arroba');
    await fill(tester, 'Contraseña', 'corta');
    await fill(tester, 'Confirma la contraseña', 'otra');
    await tap(tester, submit('Crear cuenta'));

    expect(find.text('Este campo es obligatorio.'), findsOneWidget);
    expect(find.text('Escribe un correo válido.'), findsOneWidget);
    expect(find.text('Usa al menos 8 caracteres.'), findsOneWidget);
    expect(find.text('Las contraseñas no coinciden.'), findsOneWidget);
    expect(home, findsNothing);

    await fill(tester, 'Nombre', 'Ana');
    await fill(tester, 'Correo electrónico', 'ana@ejemplo.com');
    await fill(tester, 'Contraseña', 'clave-larga');
    await fill(tester, 'Confirma la contraseña', 'clave-larga');
    await tap(tester, submit('Crear cuenta'));

    expect(find.text('¡Hola, Ana!'), findsOneWidget);
    // Una cuenta nueva solo puede consultar.
    expect(find.text('Agregar negocio'), findsNothing);
    expect(find.text('Administrar'), findsNothing);
  });

  testWidgets('no permite registrar un correo que ya tiene cuenta', (
    tester,
  ) async {
    await pumpApp(tester);
    await tap(tester, find.text('¿No tienes cuenta? Regístrate'));

    await fill(tester, 'Nombre', 'Ana');
    await fill(tester, 'Correo electrónico', InMemoryAuthRepository.demoEmail);
    await fill(tester, 'Contraseña', 'clave-larga');
    await fill(tester, 'Confirma la contraseña', 'clave-larga');
    await tap(tester, submit('Crear cuenta'));

    expect(find.text('Ya existe una cuenta con ese correo.'), findsOneWidget);
  });

  testWidgets('recuperar contraseña envía el enlace y vuelve al inicio', (
    tester,
  ) async {
    await pumpApp(tester);
    await tap(tester, find.text('¿Olvidaste tu contraseña?'));

    await fill(tester, 'Correo electrónico', 'ana@ejemplo.com');
    await tap(tester, submit('Enviar enlace'));

    expect(auth.resetEmails, ['ana@ejemplo.com']);
    expect(find.textContaining('te llegará un enlace'), findsOneWidget);
    expect(submit('Iniciar sesión'), findsOneWidget);
  });
}

class _RecordingAuthRepository extends InMemoryAuthRepository {
  final resetEmails = <String>[];

  @override
  Future<void> sendPasswordReset({required String email}) async =>
      resetEmails.add(email);
}

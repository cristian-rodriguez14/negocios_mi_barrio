import 'package:flutter_test/flutter_test.dart';
import 'package:negocios_mi_barrio/data/repositories/firebase_auth_repository.dart';
import 'package:negocios_mi_barrio/domain/models/auth_failure.dart';

void main() {
  test('no distingue entre correo inexistente y contraseña incorrecta', () {
    for (final code in [
      'invalid-credential',
      'wrong-password',
      'user-not-found',
    ]) {
      expect(authFailureFromCode(code), AuthFailure.invalidCredentials);
    }
  });

  test('un código que no conoce es un error genérico', () {
    expect(authFailureFromCode('otro'), AuthFailure.unknown);
  });
}

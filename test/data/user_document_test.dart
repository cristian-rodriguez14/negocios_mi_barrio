import 'package:flutter_test/flutter_test.dart';
import 'package:negocios_mi_barrio/data/models/user_document.dart';
import 'package:negocios_mi_barrio/domain/models/user_account.dart';

void main() {
  test('una cuenta nueva empieza activa y sin permisos', () {
    final user = userFromDocument(
      'uid',
      newUserDocument(name: 'Ana', email: 'ana@ejemplo.com'),
    );

    expect((user.id, user.name, user.email), ('uid', 'Ana', 'ana@ejemplo.com'));
    expect(user.role, UserRole.user);
    expect(user.isActive, isTrue);
    expect(user.canManageBusinesses, isFalse);
    expect(user.canManageUsers, isFalse);
  });

  test('cada rol tiene sus permisos y una cuenta desactivada, ninguno', () {
    (bool, bool) permissions(String role, [String status = 'active']) {
      final user = userFromDocument('uid', {'role': role, 'status': status});
      return (user.canManageBusinesses, user.canManageUsers);
    }

    expect(permissions('user'), (false, false));
    expect(permissions('admin'), (true, false));
    expect(permissions('superAdmin'), (true, true));
    expect(permissions('superAdmin', 'inactive'), (false, false));
    expect(permissions('superadmin'), (false, false));
  });

  test('sin estado, la cuenta queda desactivada', () {
    expect(userFromDocument('uid', {'role': 'admin'}).isActive, isFalse);
  });
}

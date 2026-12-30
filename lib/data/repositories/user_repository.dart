import 'package:flutter/foundation.dart';

import '../../domain/models/save_result.dart';
import '../../domain/models/user_account.dart';

/// Cuentas de la app con su rol y su estado. Notifica cuando cambia [current].
///
/// Los cambios lanzan un [SaveFailure] si no se pudieron guardar.
abstract class UserRepository extends ChangeNotifier {
  /// Cuenta de quien inició sesión. `null` sin sesión o mientras se carga.
  UserAccount? get current;

  /// Si falló la carga de [current].
  bool get hasError;

  /// Vuelve a cargar [current] después de un error.
  void retry();

  /// Emite todas las cuentas al suscribirse y cada vez que cambian.
  Stream<List<UserAccount>> watchUsers();

  Future<SaveStatus> setRole(String userId, UserRole role);

  Future<SaveStatus> setActive(String userId, {required bool isActive});
}

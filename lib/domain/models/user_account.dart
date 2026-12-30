/// Lo que puede hacer una cuenta. `firestore.rules` aplica los mismos permisos.
enum UserRole {
  /// Consulta los negocios.
  user,

  /// Además agrega, corrige, elimina y restaura negocios.
  admin,

  /// Además cambia el rol y el estado de los usuarios.
  superAdmin,
}

/// Una cuenta de la app, con su rol y su estado.
class UserAccount {
  const UserAccount({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.isActive,
  });

  final String id;
  final String name;
  final String email;
  final UserRole role;

  /// Una cuenta desactivada no puede usar la app.
  final bool isActive;

  bool get canManageBusinesses => isActive && role != UserRole.user;
  bool get canManageUsers => isActive && role == UserRole.superAdmin;

  UserAccount copyWith({String? name, UserRole? role, bool? isActive}) =>
      UserAccount(
        id: id,
        name: name ?? this.name,
        email: email,
        role: role ?? this.role,
        isActive: isActive ?? this.isActive,
      );
}

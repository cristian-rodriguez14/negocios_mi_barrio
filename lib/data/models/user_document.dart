import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/models/user_account.dart';
import 'record_status.dart';

/// Convierte un documento de la colección `users` en un [UserAccount].
///
/// El ID del documento es el UID de Firebase Authentication. Formato:
/// ```
/// name: string
/// email: string
/// role: string    // un nombre de UserRole: user, admin o superAdmin
/// status: string  // active o inactive
/// createdAt: timestamp
/// ```
/// Ante un rol o un estado desconocido se asume el que da menos permisos.
UserAccount userFromDocument(String id, Map<String, dynamic> data) =>
    UserAccount(
      id: id,
      name: _text(data['name']),
      email: _text(data['email']),
      role: UserRole.values.asNameMap()[data['role']] ?? UserRole.user,
      isActive: data['status'] == RecordStatus.active,
    );

/// Una cuenta nueva siempre empieza activa y sin permisos de gestión.
Map<String, dynamic> newUserDocument({
  required String name,
  required String email,
}) => {
  'name': name,
  'email': email,
  'role': UserRole.user.name,
  'status': RecordStatus.active,
  'createdAt': FieldValue.serverTimestamp(),
};

String _text(Object? value) => value is String ? value : '';

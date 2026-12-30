import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/models/save_result.dart';
import '../../domain/models/user_account.dart';
import '../models/record_status.dart';
import '../models/user_document.dart';
import 'firestore_save.dart';
import 'user_repository.dart';

/// Cuentas en la colección `users`, que completa a Firebase Authentication con
/// el rol y el estado. Crea el documento de quien entra y todavía no lo tiene.
class FirestoreUserRepository extends UserRepository {
  FirestoreUserRepository(this._firestore, this._auth) {
    _authSubscription = _auth.userChanges().listen((user) {
      if (user?.uid == _watchedId) {
        _syncName();
      } else {
        _watch(user?.uid);
      }
    });
  }

  /// El mismo límite que valida `firestore.rules`.
  static const _maxNameLength = 100;

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  late final StreamSubscription<User?> _authSubscription;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>?
  _accountSubscription;

  String? _watchedId;
  UserAccount? _account;
  bool _isCreating = false;
  String? _syncedName;

  @override
  bool get hasError => _hasError;
  bool _hasError = false;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  @override
  UserAccount? get current =>
      _account?.id == _auth.currentUser?.uid ? _account : null;

  @override
  void retry() => _watch(_auth.currentUser?.uid);

  @override
  Stream<List<UserAccount>> watchUsers() => _users.snapshots().map(
    (snapshot) => [
      for (final doc in snapshot.docs) userFromDocument(doc.id, doc.data()),
    ],
  );

  @override
  Future<SaveStatus> setRole(String userId, UserRole role) =>
      firestoreSave(_users.doc(userId).update({'role': role.name}));

  @override
  Future<SaveStatus> setActive(String userId, {required bool isActive}) =>
      firestoreSave(
        _users.doc(userId).update({
          'status': RecordStatus.of(isActive: isActive),
        }),
      );

  void _watch(String? userId) {
    unawaited(_accountSubscription?.cancel());
    _accountSubscription = null;
    _watchedId = userId;
    _account = null;
    _hasError = false;
    _isCreating = false;
    _syncedName = null;
    notifyListeners();
    if (userId == null) return;

    _accountSubscription = _users
        .doc(userId)
        .snapshots(includeMetadataChanges: true)
        .listen(_onSnapshot, onError: (Object error) => _fail(userId, error));
  }

  void _onSnapshot(DocumentSnapshot<Map<String, dynamic>> snapshot) {
    final data = snapshot.data();
    if (data == null) {
      // Sin conexión no se sabe si la cuenta existe en el servidor.
      if (!snapshot.metadata.isFromCache) unawaited(_create(snapshot.id));
      return;
    }
    // Las reglas exigen que la cuenta ya exista en el servidor para leer los
    // negocios, así que no basta con la copia local.
    if (_isCreating && snapshot.metadata.hasPendingWrites) return;

    _account = userFromDocument(snapshot.id, data);
    _hasError = false;
    notifyListeners();
    _syncName();
  }

  Future<void> _create(String userId) async {
    if (_isCreating || _hasError) return;
    _isCreating = true;
    try {
      await _users
          .doc(userId)
          .set(
            newUserDocument(
              name: _authName,
              email: _auth.currentUser?.email ?? '',
            ),
          );
    } on FirebaseException catch (error) {
      _fail(userId, error);
    } finally {
      if (userId == _watchedId) _isCreating = false;
    }
  }

  /// Copia el nombre de la sesión, que el usuario edita en su perfil, para que
  /// aparezca en la gestión de usuarios.
  void _syncName() {
    final account = current;
    final name = _authName;
    if (account == null || !account.isActive) return;
    // Un intento por nombre: si se rechaza, no se repite sin fin.
    if (name == account.name || name == _syncedName) return;
    _syncedName = name;
    unawaited(
      _users.doc(account.id).update({'name': name}).catchError((Object error) {
        log('No se copió el nombre', name: 'firestore', error: error);
      }),
    );
  }

  String get _authName {
    final name = _auth.currentUser?.displayName ?? '';
    return name.length <= _maxNameLength
        ? name
        : name.substring(0, _maxNameLength);
  }

  void _fail(String userId, Object error) {
    // Al cerrar sesión, Firestore rechaza la lectura que quedaba abierta.
    if (userId != _watchedId || _auth.currentUser?.uid != userId) return;
    log('No se cargó la cuenta', name: 'firestore', error: error);
    _account = null;
    _hasError = true;
    notifyListeners();
  }

  @override
  void dispose() {
    unawaited(_authSubscription.cancel());
    unawaited(_accountSubscription?.cancel());
    super.dispose();
  }
}

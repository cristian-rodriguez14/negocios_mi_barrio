// Dobles mínimos de Firebase: solo lo que usa el repositorio.
// ignore_for_file: subtype_of_sealed_class

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:negocios_mi_barrio/data/repositories/firestore_user_repository.dart';
import 'package:negocios_mi_barrio/domain/models/user_account.dart';

void main() {
  late _FakeAuth auth;
  late _FakeDocument document;
  late FirestoreUserRepository repository;

  const stored = {
    'name': 'Ana',
    'email': 'ana@ejemplo.com',
    'role': 'admin',
    'status': 'active',
  };

  setUp(() {
    auth = _FakeAuth();
    document = _FakeDocument();
    repository = FirestoreUserRepository(_FakeFirestore(document), auth);
    addTearDown(repository.dispose);
  });

  Future<void> signIn({String name = 'Ana'}) async {
    auth.emit(_FakeUser(name));
    await pumpEventQueue();
  }

  Future<void> receive(
    Map<String, dynamic>? data, {
    bool isFromCache = false,
    bool hasPendingWrites = false,
  }) async {
    document.changes.add(
      _FakeSnapshot(data, _FakeMetadata(hasPendingWrites, isFromCache)),
    );
    await pumpEventQueue();
  }

  test('crea la cuenta y espera a que el servidor la confirme', () async {
    await signIn();
    await receive(null);

    final created = document.sets.single;
    expect(created['email'], 'ana@ejemplo.com');
    expect(created['role'], 'user');
    expect(created['status'], 'active');

    await receive(created, hasPendingWrites: true);
    expect(repository.current, isNull);

    document.setResult.complete();
    await receive(created);
    expect(repository.current?.role, UserRole.user);
  });

  test('sin conexión no crea una cuenta que quizás ya existe', () async {
    await signIn();
    await receive(null, isFromCache: true);

    expect(document.sets, isEmpty);
    expect(repository.current, isNull);
    expect(repository.hasError, isFalse);
  });

  test('si se rechaza la creación, avisa y no insiste sola', () async {
    await signIn();
    await receive(null);
    document.setResult.completeError(
      FirebaseException(plugin: 'firestore', code: 'permission-denied'),
    );
    await receive(null);

    expect(repository.hasError, isTrue);
    expect(document.sets, hasLength(1));
  });

  test('copia el nombre del perfil una sola vez', () async {
    await signIn(name: 'Ana María');
    await receive(stored);
    await receive(stored);

    expect(document.updates, [
      {'name': 'Ana María'},
    ]);
  });

  test('al cerrar sesión olvida la cuenta e ignora el error', () async {
    await signIn();
    await receive(stored);
    expect(repository.current?.role, UserRole.admin);

    auth.currentUser = null;
    expect(repository.current, isNull);
    document.changes.addError(
      FirebaseException(plugin: 'firestore', code: 'permission-denied'),
    );
    await pumpEventQueue();
    expect(repository.hasError, isFalse);
  });
}

class _FakeAuth extends Fake implements FirebaseAuth {
  final _users = StreamController<User?>.broadcast();

  @override
  User? currentUser;

  void emit(User? user) {
    currentUser = user;
    _users.add(user);
  }

  @override
  Stream<User?> userChanges() => _users.stream;
}

class _FakeUser extends Fake implements User {
  _FakeUser(this.displayName);

  @override
  final String displayName;

  @override
  String get uid => 'uid';

  @override
  String get email => 'ana@ejemplo.com';
}

class _FakeFirestore extends Fake implements FirebaseFirestore {
  _FakeFirestore(this._document);

  final _FakeDocument _document;

  @override
  CollectionReference<Map<String, dynamic>> collection(String path) =>
      _FakeCollection(_document);
}

class _FakeCollection extends Fake
    implements CollectionReference<Map<String, dynamic>> {
  _FakeCollection(this._document);

  final _FakeDocument _document;

  @override
  DocumentReference<Map<String, dynamic>> doc([String? path]) => _document;
}

class _FakeDocument extends Fake
    implements DocumentReference<Map<String, dynamic>> {
  final changes =
      StreamController<DocumentSnapshot<Map<String, dynamic>>>.broadcast();
  final sets = <Map<String, dynamic>>[];
  final updates = <Map<Object, Object?>>[];
  final setResult = Completer<void>();

  @override
  Stream<DocumentSnapshot<Map<String, dynamic>>> snapshots({
    bool includeMetadataChanges = false,
    ListenSource source = ListenSource.defaultSource,
  }) => changes.stream;

  @override
  Future<void> set(Map<String, dynamic> data, [SetOptions? options]) {
    sets.add(data);
    return setResult.future;
  }

  @override
  Future<void> update(Map<Object, Object?> data) async => updates.add(data);
}

class _FakeSnapshot extends Fake
    implements DocumentSnapshot<Map<String, dynamic>> {
  _FakeSnapshot(this._data, this.metadata);

  final Map<String, dynamic>? _data;

  @override
  final SnapshotMetadata metadata;

  @override
  String get id => 'uid';

  @override
  Map<String, dynamic>? data() => _data;
}

class _FakeMetadata extends Fake implements SnapshotMetadata {
  _FakeMetadata(this.hasPendingWrites, this.isFromCache);

  @override
  final bool hasPendingWrites;

  @override
  final bool isFromCache;
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/auth_repository.dart';
import '../data/repositories/business_repository.dart';
import '../data/repositories/firebase_auth_repository.dart';
import '../data/repositories/firestore_business_repository.dart';
import '../data/repositories/firestore_user_repository.dart';
import '../data/repositories/in_memory_auth_repository.dart';
import '../data/repositories/in_memory_business_repository.dart';
import '../data/repositories/in_memory_user_repository.dart';
import '../data/repositories/user_repository.dart';
import 'sample_businesses.dart';

List<SingleChildWidget> productionProviders() => providersFor(
  auth: FirebaseAuthRepository(FirebaseAuth.instance),
  businesses: FirestoreBusinessRepository(
    FirebaseFirestore.instance,
    FirebaseAuth.instance,
  ),
  users: FirestoreUserRepository(
    FirebaseFirestore.instance,
    FirebaseAuth.instance,
  ),
);

List<SingleChildWidget> developmentProviders() {
  final auth = InMemoryAuthRepository();
  return providersFor(
    auth: auth,
    businesses: InMemoryBusinessRepository(sampleBusinesses),
    users: InMemoryUserRepository(auth),
  );
}

/// Dependencias comunes a todos los entornos; solo cambia el origen de datos.
List<SingleChildWidget> providersFor({
  required AuthRepository auth,
  required BusinessRepository businesses,
  required UserRepository users,
}) => [
  ChangeNotifierProvider<AuthRepository>.value(value: auth),
  Provider<BusinessRepository>.value(value: businesses),
  ChangeNotifierProvider<UserRepository>.value(value: users),
];

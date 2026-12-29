import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/auth_repository.dart';
import '../data/repositories/business_repository.dart';
import '../data/repositories/firebase_auth_repository.dart';
import '../data/repositories/firestore_business_repository.dart';
import '../data/repositories/in_memory_auth_repository.dart';
import '../data/repositories/in_memory_business_repository.dart';
import 'sample_businesses.dart';

List<SingleChildWidget> productionProviders() => providersFor(
  auth: FirebaseAuthRepository(FirebaseAuth.instance),
  businesses: FirestoreBusinessRepository(
    FirebaseFirestore.instance,
    FirebaseAuth.instance,
  ),
);

List<SingleChildWidget> developmentProviders() => providersFor(
  auth: InMemoryAuthRepository(),
  businesses: InMemoryBusinessRepository(sampleBusinesses),
);

/// Dependencias comunes a todos los entornos; solo cambia el origen de datos.
List<SingleChildWidget> providersFor({
  required AuthRepository auth,
  required BusinessRepository businesses,
}) => [
  ChangeNotifierProvider<AuthRepository>.value(value: auth),
  Provider<BusinessRepository>.value(value: businesses),
];

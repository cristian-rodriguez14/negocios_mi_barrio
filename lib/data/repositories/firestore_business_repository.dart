import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/models/business.dart';
import '../models/business_document.dart';
import 'business_repository.dart';

class FirestoreBusinessRepository implements BusinessRepository {
  const FirestoreBusinessRepository(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Stream<List<Business>> watchBusinesses() => _firestore
      .collection('businesses')
      .orderBy('name')
      .snapshots()
      .map((snapshot) => snapshot.docs.map(_parse).nonNulls.toList());

  /// Un documento mal formado se registra y se omite, para que no impida ver
  /// los demás negocios.
  Business? _parse(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    try {
      return businessFromDocument(doc.id, doc.data());
    } on FormatException catch (error) {
      log('Negocio ${doc.id} omitido', name: 'firestore', error: error);
      return null;
    }
  }
}

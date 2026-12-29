import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/models/business.dart';
import '../../domain/models/business_category.dart';
import '../../domain/models/business_save.dart';
import '../../domain/models/opening_hours.dart';
import '../models/business_document.dart';
import 'business_repository.dart';

class FirestoreBusinessRepository implements BusinessRepository {
  const FirestoreBusinessRepository(this._firestore, this._auth);

  /// Sin conexión, Firestore guarda en el teléfono y no responde hasta
  /// sincronizar; pasado este tiempo se da por pendiente.
  static const _syncTimeout = Duration(seconds: 8);

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  CollectionReference<Map<String, dynamic>> get _businesses =>
      _firestore.collection('businesses');

  @override
  Stream<List<Business>> watchBusinesses() => _businesses
      .orderBy('name')
      .snapshots()
      .map((snapshot) => snapshot.docs.map(_parse).nonNulls.toList());

  @override
  Future<BusinessSaveStatus> addBusiness({
    required String name,
    required BusinessCategory category,
    required String address,
    required double latitude,
    required double longitude,
    required OpeningHours openingHours,
  }) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) throw BusinessSaveFailure.permissionDenied;

    try {
      await _businesses
          .add(
            businessToDocument(
              name: name,
              category: category,
              address: address,
              latitude: latitude,
              longitude: longitude,
              openingHours: openingHours,
              createdBy: userId,
            ),
          )
          .timeout(_syncTimeout);
      return BusinessSaveStatus.synced;
    } on TimeoutException {
      return BusinessSaveStatus.pending;
    } on FirebaseException catch (error, stackTrace) {
      log(error.code, name: 'firestore', error: error, stackTrace: stackTrace);
      throw error.code == 'permission-denied'
          ? BusinessSaveFailure.permissionDenied
          : BusinessSaveFailure.unknown;
    }
  }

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

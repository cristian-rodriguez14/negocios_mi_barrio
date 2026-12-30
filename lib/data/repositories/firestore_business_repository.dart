import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/models/business.dart';
import '../../domain/models/business_category.dart';
import '../../domain/models/opening_hours.dart';
import '../../domain/models/save_result.dart';
import '../models/business_document.dart';
import '../models/record_status.dart';
import 'business_repository.dart';
import 'firestore_save.dart';

class FirestoreBusinessRepository implements BusinessRepository {
  const FirestoreBusinessRepository(this._firestore, this._auth);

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
  Future<SaveStatus> addBusiness({
    required String name,
    required BusinessCategory category,
    required String address,
    required double latitude,
    required double longitude,
    required OpeningHours openingHours,
  }) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) throw SaveFailure.permissionDenied;

    return firestoreSave(
      _businesses.add({
        ...businessToDocument(
          name: name,
          category: category,
          address: address,
          latitude: latitude,
          longitude: longitude,
          openingHours: openingHours,
        ),
        'createdBy': userId,
        'status': RecordStatus.active,
      }),
    );
  }

  @override
  Future<SaveStatus> updateBusiness(Business business) => firestoreSave(
    _businesses
        .doc(business.id)
        .update(
          businessToDocument(
            name: business.name,
            category: business.category,
            address: business.address,
            latitude: business.latitude,
            longitude: business.longitude,
            openingHours: business.openingHours,
          ),
        ),
  );

  @override
  Future<SaveStatus> setBusinessActive(String id, {required bool isActive}) =>
      firestoreSave(
        _businesses.doc(id).update({
          'status': RecordStatus.of(isActive: isActive),
        }),
      );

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

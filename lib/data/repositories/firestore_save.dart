import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/models/save_result.dart';

/// Sin conexión, Firestore guarda en el teléfono y no responde hasta
/// sincronizar; pasado este tiempo se da por pendiente.
const _syncTimeout = Duration(seconds: 8);

/// Espera una escritura de Firestore y traduce su resultado.
Future<SaveStatus> firestoreSave(Future<void> write) async {
  try {
    await write.timeout(_syncTimeout);
    return SaveStatus.synced;
  } on TimeoutException {
    return SaveStatus.pending;
  } on FirebaseException catch (error, stackTrace) {
    log(error.code, name: 'firestore', error: error, stackTrace: stackTrace);
    throw error.code == 'permission-denied'
        ? SaveFailure.permissionDenied
        : SaveFailure.unknown;
  }
}

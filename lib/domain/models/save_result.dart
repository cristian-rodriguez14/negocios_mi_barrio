/// Cómo quedó un cambio que se pudo guardar.
enum SaveStatus {
  /// El servidor lo confirmó.
  synced,

  /// Está en el teléfono y se subirá cuando haya conexión.
  pending,
}

/// Motivo por el que no se guardó un cambio, sin depender de Firebase.
enum SaveFailure implements Exception { permissionDenied, unknown }

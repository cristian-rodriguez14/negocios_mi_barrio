/// Cómo quedó un negocio que se pudo guardar.
enum BusinessSaveStatus {
  /// El servidor lo confirmó.
  synced,

  /// Está en el teléfono y se subirá cuando haya conexión.
  pending,
}

/// Motivo por el que no se guardó un negocio, sin depender de Firebase.
enum BusinessSaveFailure implements Exception { permissionDenied, unknown }

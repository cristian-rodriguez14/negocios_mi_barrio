/// Motivo por el que falló una operación de cuenta, sin depender de Firebase.
enum AuthFailure implements Exception {
  invalidCredentials,
  emailInUse,
  invalidEmail,
  weakPassword,
  tooManyRequests,
  network,
  unknown,
}

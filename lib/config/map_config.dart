/// Posición inicial del mapa cuando todavía no hay negocios registrados.
///
/// Por ahora apunta al centro de Bogotá; cámbiala por la de tu barrio.
abstract final class MapConfig {
  static const double initialLatitude = 4.5981;
  static const double initialLongitude = -74.0760;
  static const double initialZoom = 16;
}

import 'opening_hours.dart';

/// Un negocio del barrio.
class Business {
  const Business({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.openingHours,
  });

  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final OpeningHours openingHours;
}

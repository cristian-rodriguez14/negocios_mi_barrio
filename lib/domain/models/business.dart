import '../../utils/search_text.dart';
import 'business_category.dart';
import 'opening_hours.dart';

/// Un negocio del barrio.
class Business {
  const Business({
    required this.id,
    required this.name,
    required this.category,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.openingHours,
    this.isActive = true,
  });

  final String id;
  final String name;
  final BusinessCategory category;
  final String address;
  final double latitude;
  final double longitude;
  final OpeningHours openingHours;

  /// Un negocio eliminado queda inactivo: solo se ve en la administración.
  final bool isActive;

  Business copyWith({bool? isActive}) => Business(
    id: id,
    name: name,
    category: category,
    address: address,
    latitude: latitude,
    longitude: longitude,
    openingHours: openingHours,
    isActive: isActive ?? this.isActive,
  );

  /// Si el nombre o la dirección contienen [query] y es de [category].
  ///
  /// Una búsqueda vacía o una categoría `null` no filtran.
  bool matches({String query = '', BusinessCategory? category}) =>
      (category == null || category == this.category) &&
      normalizeForSearch('$name $address').contains(normalizeForSearch(query));
}

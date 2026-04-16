class AddressEntity {
  final int id;
  final String userId;
  final String name;
  final String area;
  final String street;
  final String buildingNumber;
  final String details;
  final String latitude;
  final String longitude;
  final bool isDefault;

  AddressEntity({
    required this.id,
    required this.userId,
    required this.name,
    required this.area,
    required this.street,
    required this.buildingNumber,
    required this.details,
    required this.latitude,
    required this.longitude,
    required this.isDefault,
  });
}

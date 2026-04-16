import 'package:json_annotation/json_annotation.dart';

part 'address_params.g.dart';

@JsonSerializable()
class AddressParams {
  final String name;
  final String area;
  final String street;
  final String buildingNumber;
  final String details;
  final double latitude;
  final double longitude;

  AddressParams({
    required this.name,
    required this.area,
    required this.street,
    required this.buildingNumber,
    required this.details,
    required this.latitude,
    required this.longitude,
  });

  factory AddressParams.fromJson(Map<String, dynamic> json) =>
      _$AddressParamsFromJson(json);

  Map<String, dynamic> toJson() => _$AddressParamsToJson(this);
}

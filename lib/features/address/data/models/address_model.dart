import 'package:json_annotation/json_annotation.dart';

part 'address_model.g.dart';

@JsonSerializable()
class AddressModel {
  final int? id;
  final String? userId;
  final String? name;
  final String? area;
  final String? street;
  final String? buildingNumber;
  final String? details;
  final String? latitude;
  final String? longitude;
  final bool? isDefault;

  AddressModel({
    this.id,
    this.userId,
    this.name,
    this.area,
    this.street,
    this.buildingNumber,
    this.details,
    this.latitude,
    this.longitude,
    this.isDefault,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddressModelToJson(this);
}

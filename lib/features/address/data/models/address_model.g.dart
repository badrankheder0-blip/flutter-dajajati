// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddressModel _$AddressModelFromJson(Map<String, dynamic> json) => AddressModel(
  id: (json['id'] as num?)?.toInt(),
  userId: json['userId'] as String?,
  name: json['name'] as String?,
  area: json['area'] as String?,
  street: json['street'] as String?,
  buildingNumber: json['buildingNumber'] as String?,
  details: json['details'] as String?,
  latitude: json['latitude'] as String?,
  longitude: json['longitude'] as String?,
  isDefault: json['isDefault'] as bool?,
);

Map<String, dynamic> _$AddressModelToJson(AddressModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'area': instance.area,
      'street': instance.street,
      'buildingNumber': instance.buildingNumber,
      'details': instance.details,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'isDefault': instance.isDefault,
    };

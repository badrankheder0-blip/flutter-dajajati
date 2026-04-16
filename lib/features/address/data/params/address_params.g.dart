// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddressParams _$AddressParamsFromJson(Map<String, dynamic> json) =>
    AddressParams(
      name: json['name'] as String,
      area: json['area'] as String,
      street: json['street'] as String,
      buildingNumber: json['buildingNumber'] as String,
      details: json['details'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$AddressParamsToJson(AddressParams instance) =>
    <String, dynamic>{
      'name': instance.name,
      'area': instance.area,
      'street': instance.street,
      'buildingNumber': instance.buildingNumber,
      'details': instance.details,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

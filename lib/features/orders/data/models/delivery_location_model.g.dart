// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryLocationModel _$DeliveryLocationModelFromJson(
  Map<String, dynamic> json,
) => DeliveryLocationModel(
  latitude: json['latitude'] as num?,
  longitude: json['longitude'] as num?,
  accuracy: json['accuracy'] as num?,
);

Map<String, dynamic> _$DeliveryLocationModelToJson(
  DeliveryLocationModel instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'accuracy': instance.accuracy,
};

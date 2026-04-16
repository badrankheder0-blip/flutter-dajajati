// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_delivery_cost_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetDeliveryCostParams _$GetDeliveryCostParamsFromJson(
  Map<String, dynamic> json,
) => GetDeliveryCostParams(
  lng: json['lng'] as String?,
  lat: json['lat'] as String?,
  addressId: (json['addressId'] as num).toInt(),
);

Map<String, dynamic> _$GetDeliveryCostParamsToJson(
  GetDeliveryCostParams instance,
) => <String, dynamic>{
  'lng': ?instance.lng,
  'lat': ?instance.lat,
  'addressId': instance.addressId,
};

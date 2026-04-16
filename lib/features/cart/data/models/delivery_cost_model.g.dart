// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_cost_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryCostModel _$DeliveryCostModelFromJson(Map<String, dynamic> json) =>
    DeliveryCostModel(
      inZone: json['inZone'] as bool?,
      branchId: (json['branchId'] as num?)?.toInt(),
      branchName: json['branchName'] as String?,
      zoneId: (json['zoneId'] as num?)?.toInt(),
      zoneName: json['zoneName'] as String?,
      deliveryFee: json['deliveryFee'] as num?,
      estimatedDeliveryTimeMinutes:
          json['estimatedDeliveryTimeMinutes'] as num?,
      distanceKm: json['distanceKm'] as num?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$DeliveryCostModelToJson(DeliveryCostModel instance) =>
    <String, dynamic>{
      'inZone': instance.inZone,
      'branchId': instance.branchId,
      'branchName': instance.branchName,
      'zoneId': instance.zoneId,
      'zoneName': instance.zoneName,
      'deliveryFee': instance.deliveryFee,
      'estimatedDeliveryTimeMinutes': instance.estimatedDeliveryTimeMinutes,
      'distanceKm': instance.distanceKm,
      'message': instance.message,
    };

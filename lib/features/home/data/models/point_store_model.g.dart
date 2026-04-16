// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'point_store_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PointStoreModel _$PointStoreModelFromJson(Map<String, dynamic> json) =>
    PointStoreModel(
      id: (json['id'] as num?)?.toInt(),
      rewardName: json['rewardName'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      requiredPoints: json['requiredPoints'] as num?,
      discountType: json['discountType'] as String?,
      discountValue: PointStoreModel.discountValueToJson(json['discountValue']),
      appliesto: $enumDecodeNullable(_$CouponTypeEnumMap, json['appliesto']),
      status: $enumDecodeNullable(_$CouponStatusEnumMap, json['status']),
      userPoints: json['userPoints'] as num?,
    );

Map<String, dynamic> _$PointStoreModelToJson(PointStoreModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rewardName': instance.rewardName,
      'title': instance.title,
      'description': instance.description,
      'requiredPoints': instance.requiredPoints,
      'discountType': instance.discountType,
      'discountValue': instance.discountValue,
      'appliesto': _$CouponTypeEnumMap[instance.appliesto],
      'status': _$CouponStatusEnumMap[instance.status],
      'userPoints': instance.userPoints,
    };

const _$CouponTypeEnumMap = {
  CouponType.orderSubtotal: 'ORDER_SUBTOTAL',
  CouponType.deliveryFee: 'DELIVERY_FEE',
};

const _$CouponStatusEnumMap = {
  CouponStatus.eligible: 'Eligible',
  CouponStatus.notEligible: 'NotEligible',
  CouponStatus.active: 'Active',
  CouponStatus.notActive: 'NotActive',
};

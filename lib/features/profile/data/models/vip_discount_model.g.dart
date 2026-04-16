// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vip_discount_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VipDiscountModel _$VipDiscountModelFromJson(Map<String, dynamic> json) =>
    VipDiscountModel(
      id: (json['id'] as num?)?.toInt(),
      discountType: json['discountType'] as String?,
      discountValue: json['discountValue'] as num?,
      deliveryDiscount: json['deliveryDiscount'] as num?,
      notificationText: json['notificationText'] as String?,
      status: $enumDecodeNullable(_$CouponStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$VipDiscountModelToJson(VipDiscountModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'discountType': instance.discountType,
      'discountValue': instance.discountValue,
      'deliveryDiscount': instance.deliveryDiscount,
      'notificationText': instance.notificationText,
      'status': _$CouponStatusEnumMap[instance.status],
    };

const _$CouponStatusEnumMap = {
  CouponStatus.eligible: 'Eligible',
  CouponStatus.notEligible: 'NotEligible',
  CouponStatus.active: 'Active',
  CouponStatus.notActive: 'NotActive',
};

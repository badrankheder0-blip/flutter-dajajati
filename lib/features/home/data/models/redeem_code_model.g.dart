// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'redeem_code_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RedeemCodeModel _$RedeemCodeModelFromJson(Map<String, dynamic> json) =>
    RedeemCodeModel(
      code: json['code'] as String?,
      remainingUses: (json['remainingUses'] as num?)?.toInt(),
      status: $enumDecodeNullable(_$CouponStatusEnumMap, json['status']),
      rewardId: (json['rewardId'] as num?)?.toInt(),
      rewardName: json['rewardName'] as String?,
    );

Map<String, dynamic> _$RedeemCodeModelToJson(RedeemCodeModel instance) =>
    <String, dynamic>{
      'code': instance.code,
      'remainingUses': instance.remainingUses,
      'status': _$CouponStatusEnumMap[instance.status],
      'rewardId': instance.rewardId,
      'rewardName': instance.rewardName,
    };

const _$CouponStatusEnumMap = {
  CouponStatus.eligible: 'Eligible',
  CouponStatus.notEligible: 'NotEligible',
  CouponStatus.active: 'Active',
  CouponStatus.notActive: 'NotActive',
};

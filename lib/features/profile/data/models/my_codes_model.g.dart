// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_codes_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyCodesModel _$MyCodesModelFromJson(Map<String, dynamic> json) => MyCodesModel(
  id: (json['id'] as num?)?.toInt(),
  code: json['code'] as String?,
  status: $enumDecodeNullable(_$CouponStatusEnumMap, json['status']),
  remainingUses: (json['remainingUses'] as num?)?.toInt(),
  reward: json['reward'] == null
      ? null
      : PointStoreModel.fromJson(json['reward'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MyCodesModelToJson(MyCodesModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'status': _$CouponStatusEnumMap[instance.status],
      'remainingUses': instance.remainingUses,
      'reward': instance.reward,
    };

const _$CouponStatusEnumMap = {
  CouponStatus.eligible: 'Eligible',
  CouponStatus.notEligible: 'NotEligible',
  CouponStatus.active: 'Active',
  CouponStatus.notActive: 'NotActive',
};

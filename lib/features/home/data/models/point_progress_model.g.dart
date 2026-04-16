// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'point_progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PointProgressModel _$PointProgressModelFromJson(Map<String, dynamic> json) =>
    PointProgressModel(
      userPoints: json['userPoints'] as num?,
      nextReward: json['nextReward'] == null
          ? null
          : ProgressRewardModel.fromJson(
              json['nextReward'] as Map<String, dynamic>,
            ),
      progressPercent: json['progressPercent'] as num?,
      rewards: (json['rewards'] as List<dynamic>?)
          ?.map((e) => ProgressRewardModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PointProgressModelToJson(PointProgressModel instance) =>
    <String, dynamic>{
      'userPoints': instance.userPoints,
      'nextReward': instance.nextReward,
      'progressPercent': instance.progressPercent,
      'rewards': instance.rewards,
    };

ProgressRewardModel _$ProgressRewardModelFromJson(Map<String, dynamic> json) =>
    ProgressRewardModel(
      id: (json['id'] as num?)?.toInt(),
      rewardName: json['rewardName'] as String?,
      requiredPoints: json['requiredPoints'] as num?,
      progressPercent: json['progressPercent'] as num?,
      status: $enumDecodeNullable(_$CouponStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$ProgressRewardModelToJson(
  ProgressRewardModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'rewardName': instance.rewardName,
  'requiredPoints': instance.requiredPoints,
  'progressPercent': instance.progressPercent,
  'status': _$CouponStatusEnumMap[instance.status],
};

const _$CouponStatusEnumMap = {
  CouponStatus.eligible: 'Eligible',
  CouponStatus.notEligible: 'NotEligible',
  CouponStatus.active: 'Active',
  CouponStatus.notActive: 'NotActive',
};

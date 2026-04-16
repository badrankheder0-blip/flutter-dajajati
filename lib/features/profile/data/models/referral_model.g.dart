// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReferralModel _$ReferralModelFromJson(Map<String, dynamic> json) =>
    ReferralModel(
      referralCode: json['referralCode'] as String?,
      inviteLink: json['inviteLink'] as String?,
      pointsPerReferral: json['pointsPerReferral'] as num?,
    );

Map<String, dynamic> _$ReferralModelToJson(ReferralModel instance) =>
    <String, dynamic>{
      'referralCode': instance.referralCode,
      'inviteLink': instance.inviteLink,
      'pointsPerReferral': instance.pointsPerReferral,
    };

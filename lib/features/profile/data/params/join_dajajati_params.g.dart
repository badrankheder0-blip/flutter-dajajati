// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_dajajati_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoinDajajatiParams _$JoinDajajatiParamsFromJson(Map<String, dynamic> json) =>
    JoinDajajatiParams(
      fullName: json['fullName'] as String,
      currentPosition: json['currentPosition'] as String,
      phoneNumber: json['phoneNumber'] as String,
      state: json['state'] as String,
      education: json['education'] as String,
      experienceYears: json['experienceYears'] as String,
      describeYourself: json['describeYourself'] as String?,
    );

Map<String, dynamic> _$JoinDajajatiParamsToJson(JoinDajajatiParams instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'currentPosition': instance.currentPosition,
      'phoneNumber': instance.phoneNumber,
      'state': instance.state,
      'education': instance.education,
      'experienceYears': instance.experienceYears,
      'describeYourself': ?instance.describeYourself,
    };

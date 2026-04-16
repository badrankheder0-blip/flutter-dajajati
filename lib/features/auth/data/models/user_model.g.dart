// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  countryCode: json['countryCode'] as String?,
  phoneNumber: json['phoneNumber'] as String?,
  email: json['email'] as String?,
  type: $enumDecodeNullable(_$UserTypeEnumMap, json['type']),
  gender: $enumDecodeNullable(_$GenderTypeEnumMap, json['gender']),
  dateOfBirth: json['dateOfBirth'] as String?,
  points: json['points'] as num?,
  referralCode: json['referralCode'] as String?,
  aiRating: json['ai_rating'] as bool?,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'countryCode': instance.countryCode,
  'phoneNumber': instance.phoneNumber,
  'email': instance.email,
  'type': _$UserTypeEnumMap[instance.type],
  'gender': _$GenderTypeEnumMap[instance.gender],
  'dateOfBirth': instance.dateOfBirth,
  'points': instance.points,
  'referralCode': instance.referralCode,
  'ai_rating': instance.aiRating,
};

const _$UserTypeEnumMap = {
  UserType.customer: 'CUSTOMER',
  UserType.customerVIP: 'CUSTOMER_VIP',
  UserType.driver: 'DRIVER',
};

const _$GenderTypeEnumMap = {
  GenderType.male: 'MALE',
  GenderType.female: 'FEMALE',
};

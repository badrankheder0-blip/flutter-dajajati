// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterParams _$RegisterParamsFromJson(Map<String, dynamic> json) =>
    RegisterParams(
      name: json['name'] as String,
      countryCode: json['countryCode'] as String,
      phoneNumber: json['phoneNumber'] as String,
      email: json['email'] as String?,
      dateOfBirth: json['dateOfBirth'] as String,
      gender: $enumDecode(_$GenderTypeEnumMap, json['gender']),
      address: AddressParams.fromJson(json['address'] as Map<String, dynamic>),
      referralCode: json['referralCode'] as String?,
    );

Map<String, dynamic> _$RegisterParamsToJson(RegisterParams instance) =>
    <String, dynamic>{
      'name': instance.name,
      'countryCode': instance.countryCode,
      'phoneNumber': instance.phoneNumber,
      'email': instance.email,
      'dateOfBirth': instance.dateOfBirth,
      'gender': _$GenderTypeEnumMap[instance.gender]!,
      'address': instance.address,
      'referralCode': instance.referralCode,
    };

const _$GenderTypeEnumMap = {
  GenderType.male: 'MALE',
  GenderType.female: 'FEMALE',
};

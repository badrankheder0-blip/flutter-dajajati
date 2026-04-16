// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_otp_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendOtpParams _$SendOtpParamsFromJson(Map<String, dynamic> json) =>
    SendOtpParams(
      phoneNumber: json['phoneNumber'] as String,
      countryCode: json['countryCode'] as String,
    );

Map<String, dynamic> _$SendOtpParamsToJson(SendOtpParams instance) =>
    <String, dynamic>{
      'countryCode': instance.countryCode,
      'phoneNumber': instance.phoneNumber,
    };

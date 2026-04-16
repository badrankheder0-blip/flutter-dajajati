import 'package:json_annotation/json_annotation.dart';

part 'login_params.g.dart';

@JsonSerializable()
class LoginParams {
  final String phoneNumber;
  final String countryCode;
  final String otp;

  LoginParams({
    required this.phoneNumber,
    required this.countryCode,
    required this.otp,
  });

  factory LoginParams.fromJson(Map<String, dynamic> json) =>
      _$LoginParamsFromJson(json);

  Map<String, dynamic> toJson() => _$LoginParamsToJson(this);
}

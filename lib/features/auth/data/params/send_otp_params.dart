import 'package:json_annotation/json_annotation.dart';

part 'send_otp_params.g.dart';

@JsonSerializable()
class SendOtpParams {
  final String countryCode;
  final String phoneNumber;

  SendOtpParams({required this.phoneNumber, required this.countryCode});

  factory SendOtpParams.fromJson(Map<String, dynamic> json) =>
      _$SendOtpParamsFromJson(json);

  Map<String, dynamic> toJson() => _$SendOtpParamsToJson(this);
}

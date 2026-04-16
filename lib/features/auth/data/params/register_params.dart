import 'package:dajajati/features/address/data/params/address_params.dart';
import 'package:dajajati/features/auth/data/enum/gender_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'register_params.g.dart';

@JsonSerializable()
class RegisterParams {
  final String name;
  final String countryCode;
  final String phoneNumber;
  final String? email;
  final String dateOfBirth;
  final GenderType gender;
  final AddressParams address;
  final String? referralCode;

  RegisterParams({
    required this.name,
    required this.countryCode,
    required this.phoneNumber,
    this.email,
    required this.dateOfBirth,
    required this.gender,
    required this.address,
    this.referralCode,
  });

  factory RegisterParams.fromJson(Map<String, dynamic> json) =>
      _$RegisterParamsFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterParamsToJson(this);
}

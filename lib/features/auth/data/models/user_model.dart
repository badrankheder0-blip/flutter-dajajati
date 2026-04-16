import 'package:dajajati/features/auth/data/enum/gender_type.dart';
import 'package:dajajati/features/auth/data/enum/user_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final String? id;
  final String? name;
  final String? countryCode;
  final String? phoneNumber;
  final String? email;
  final UserType? type;
  final GenderType? gender;
  final String? dateOfBirth;
  final num? points;
  final String? referralCode;
  @JsonKey(name: 'ai_rating')
  final bool? aiRating;

  UserModel({
    this.id,
    this.name,
    this.countryCode,
    this.phoneNumber,
    this.email,
    this.type,
    this.gender,
    this.dateOfBirth,
    this.points,
    this.referralCode,
    this.aiRating,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

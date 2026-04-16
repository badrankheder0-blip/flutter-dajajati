import 'package:dajajati/features/auth/data/enum/gender_type.dart';
import 'package:dajajati/features/auth/data/enum/user_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_entity.g.dart';

@JsonSerializable()
class UserEntity {
  final String id;
  final String name;
  final String countryCode;
  final String phoneNumber;
  final String email;
  final UserType type;
  final GenderType gender;
  final String dateOfBirth;
  final num points;
  final String referralCode;
  final bool aiRating;

  UserEntity({
    required this.id,
    required this.name,
    required this.countryCode,
    required this.phoneNumber,
    required this.email,
    required this.type,
    required this.gender,
    required this.dateOfBirth,
    required this.points,
    required this.referralCode,
    required this.aiRating,
  });

  factory UserEntity.fromJson(Map<String, dynamic> json) =>
      _$UserEntityFromJson(json);

  Map<String, dynamic> toJson() => _$UserEntityToJson(this);
}

import 'package:json_annotation/json_annotation.dart';

part 'join_dajajati_params.g.dart';

@JsonSerializable(includeIfNull: false)
class JoinDajajatiParams {
  final String fullName;
  final String currentPosition;
  final String phoneNumber;
  final String state;
  final String education;
  final String experienceYears;
  final String? describeYourself;

  JoinDajajatiParams({
    required this.fullName,
    required this.currentPosition,
    required this.phoneNumber,
    required this.state,
    required this.education,
    required this.experienceYears,
    this.describeYourself,
  });

  factory JoinDajajatiParams.fromJson(Map<String, dynamic> json) =>
      _$JoinDajajatiParamsFromJson(json);

  Map<String, dynamic> toJson() => _$JoinDajajatiParamsToJson(this);
}

import 'package:json_annotation/json_annotation.dart';

part 'referral_model.g.dart';

@JsonSerializable()
class ReferralModel {
  final String? referralCode;
  final String? inviteLink;
  final num? pointsPerReferral;

  ReferralModel({this.referralCode, this.inviteLink, this.pointsPerReferral});

  factory ReferralModel.fromJson(Map<String, dynamic> json) =>
      _$ReferralModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReferralModelToJson(this);
}

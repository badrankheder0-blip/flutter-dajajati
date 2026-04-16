import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'redeem_code_model.g.dart';

@JsonSerializable()
class RedeemCodeModel {
  final String? code;
  final int? remainingUses;
  final CouponStatus? status;
  final int? rewardId;
  final String? rewardName;

  RedeemCodeModel({
    this.code,
    this.remainingUses,
    this.status,
    this.rewardId,
    this.rewardName,
  });

  factory RedeemCodeModel.fromJson(Map<String, dynamic> json) =>
      _$RedeemCodeModelFromJson(json);

  Map<String, dynamic> toJson() => _$RedeemCodeModelToJson(this);
}

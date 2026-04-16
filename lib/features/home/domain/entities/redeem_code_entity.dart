import 'package:dajajati/features/home/data/enum/coupon_status.dart';

class RedeemCodeEntity {
  final String code;
  final int remainingUses;
  final CouponStatus status;
  final int rewardId;
  final String rewardName;

  RedeemCodeEntity({
    required this.code,
    required this.remainingUses,
    required this.status,
    required this.rewardId,
    required this.rewardName,
  });
}

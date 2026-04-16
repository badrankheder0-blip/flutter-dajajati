import 'package:dajajati/features/home/data/enum/coupon_status.dart';

class PointProgressEntity {
  final num userPoints;
  final ProgressRewardEntity nextReward;
  final num progressPercent;
  final List<ProgressRewardEntity> rewards;

  PointProgressEntity({
    required this.userPoints,
    required this.nextReward,
    required this.progressPercent,
    required this.rewards,
  });
}

class ProgressRewardEntity {
  final int id;
  final String rewardName;
  final num requiredPoints;
  final num progressPercent;
  final CouponStatus status;

  ProgressRewardEntity({
    required this.id,
    required this.rewardName,
    required this.requiredPoints,
    required this.progressPercent,
    required this.status,
  });
}

import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'point_progress_model.g.dart';

@JsonSerializable()
class PointProgressModel {
  final num? userPoints;
  final ProgressRewardModel? nextReward;
  final num? progressPercent;
  final List<ProgressRewardModel>? rewards;

  PointProgressModel({
    this.userPoints,
    this.nextReward,
    this.progressPercent,
    this.rewards,
  });

  factory PointProgressModel.fromJson(Map<String, dynamic> json) =>
      _$PointProgressModelFromJson(json);

  Map<String, dynamic> toJson() => _$PointProgressModelToJson(this);
}

@JsonSerializable()
class ProgressRewardModel {
  final int? id;
  final String? rewardName;
  final num? requiredPoints;
  final num? progressPercent;
  final CouponStatus? status;

  ProgressRewardModel({
    this.id,
    this.rewardName,
    this.requiredPoints,
    this.progressPercent,
    this.status,
  });

  factory ProgressRewardModel.fromJson(Map<String, dynamic> json) =>
      _$ProgressRewardModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProgressRewardModelToJson(this);
}

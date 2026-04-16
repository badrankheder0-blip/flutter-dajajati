import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:dajajati/features/home/data/models/point_store_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_coupon_model.g.dart';

@JsonSerializable()
class CheckCouponModel {
  final int? id;
  final String? code;
  final CouponStatus? status;
  final int? remainingUses;
  final PointStoreModel? reward;

  CheckCouponModel({
    this.id,
    this.code,
    this.status,
    this.remainingUses,
    this.reward,
  });

  factory CheckCouponModel.fromJson(Map<String, dynamic> json) =>
      _$CheckCouponModelFromJson(json);

  Map<String, dynamic> toJson() => _$CheckCouponModelToJson(this);
}

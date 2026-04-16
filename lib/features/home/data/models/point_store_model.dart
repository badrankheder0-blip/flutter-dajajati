import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:dajajati/features/home/data/enum/coupon_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'point_store_model.g.dart';

@JsonSerializable()
class PointStoreModel {
  final int? id;
  final String? rewardName;
  final String? title;
  final String? description;
  final num? requiredPoints;
  final String? discountType;
  @JsonKey(fromJson: discountValueToJson)
  final num? discountValue;
  final CouponType? appliesto;
  final CouponStatus? status;
  final num? userPoints;

  PointStoreModel({
    this.id,
    this.rewardName,
    this.title,
    this.description,
    this.requiredPoints,
    this.discountType,
    this.discountValue,
    this.appliesto,
    this.status,
    this.userPoints,
  });

  static num? discountValueToJson(dynamic value) {
    if (value is num) {
      return value;
    }
    if (value is String) {
      return num.tryParse(value);
    }
    return null;
  }

  factory PointStoreModel.fromJson(Map<String, dynamic> json) =>
      _$PointStoreModelFromJson(json);

  Map<String, dynamic> toJson() => _$PointStoreModelToJson(this);
}

import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'vip_discount_model.g.dart';

@JsonSerializable()
class VipDiscountModel {
  final int? id;
  final String? discountType;
  final num? discountValue;
  final num? deliveryDiscount;
  final String? notificationText;
  final CouponStatus? status;

  VipDiscountModel({
    this.id,
    this.discountType,
    this.discountValue,
    this.deliveryDiscount,
    this.notificationText,
    this.status,
  });

  factory VipDiscountModel.fromJson(Map<String, dynamic> json) =>
      _$VipDiscountModelFromJson(json);

  Map<String, dynamic> toJson() => _$VipDiscountModelToJson(this);
}

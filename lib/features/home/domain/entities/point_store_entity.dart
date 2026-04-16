import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:dajajati/features/home/data/enum/coupon_type.dart';
import 'package:dajajati/features/home/data/enum/discount_type.dart';

class PointStoreEntity {
  final int id;
  final String rewardName;
  final String title;
  final String description;
  final num requiredPoints;
  final DiscountType discountType;
  final num discountValue;
  final CouponType appliesto;
  final CouponStatus status;
  final num userPoints;

  PointStoreEntity({
    required this.id,
    required this.rewardName,
    required this.title,
    required this.description,
    required this.requiredPoints,
    required this.discountType,
    required this.discountValue,
    required this.appliesto,
    required this.status,
    required this.userPoints,
  });
}

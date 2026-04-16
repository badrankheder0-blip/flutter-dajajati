import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:dajajati/features/home/data/enum/discount_type.dart';

class VipDiscountEntity {
  final int id;
  final DiscountType discountType;
  final num discountValue;
  final num deliveryDiscount;
  final String notificationText;
  final CouponStatus status;

  VipDiscountEntity({
    required this.id,
    required this.discountType,
    required this.discountValue,
    required this.deliveryDiscount,
    required this.notificationText,
    required this.status,
  });
}

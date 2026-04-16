import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:dajajati/features/home/domain/entities/point_store_entity.dart';

class CheckCouponEntity {
  final int id;
  final String code;
  final CouponStatus status;
  final int remainingUses;
  final PointStoreEntity reward;

  CheckCouponEntity({
    required this.id,
    required this.code,
    required this.status,
    required this.remainingUses,
    required this.reward,
  });
}

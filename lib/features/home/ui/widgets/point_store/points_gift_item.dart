import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/currency_extension.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/data/enum/coupon_status.dart';
import 'package:dajajati/features/home/data/enum/discount_type.dart';
import 'package:dajajati/features/home/domain/entities/point_store_entity.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PointsGiftItem extends StatelessWidget {
  final PointStoreEntity item;
  final void Function(int id) onTapRedeem;

  const PointsGiftItem({
    super.key,
    required this.item,
    required this.onTapRedeem,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        border: .all(
          color: Get.theme.colorScheme.tertiaryContainer,
          strokeAlign: BorderSide.strokeAlignInside,
        ),
        borderRadius: .circular(12),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                item.rewardName,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: FontSize.s16,
                  fontWeight: .w700,
                ),
              ),
              PointEligibleWidget(status: item.status),
            ],
          ),
          15.verticalSpace,
          Text(
            item.description,
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: FontSize.s14,
              fontWeight: .w400,
              color: Get.theme.colorScheme.primaryFixed,
            ),
          ),
          7.verticalSpace,
          Text(
            '${AppStrings.requiredPoints.tr} : ${item.requiredPoints}',
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: FontSize.s12,
              fontWeight: .w400,
              color: Get.theme.colorScheme.primaryFixed,
            ),
          ),
          7.verticalSpace,
          Text(
            '${AppStrings.discountValue.tr} : ${item.discountType == DiscountType.percentage ? '${item.discountValue} %' : item.discountValue.formatCurrency}',
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: FontSize.s12,
              fontWeight: .w400,
              color: Get.theme.colorScheme.primaryFixed,
            ),
          ),
          7.verticalSpace,
          if (item.status == CouponStatus.eligible)
            Center(
              child: ElevatedButton(
                onPressed: () => onTapRedeem(item.id),
                child: Text(
                  AppStrings.replacePointsForCode.tr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w700,
                    fontSize: FontSize.s12,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class PointEligibleWidget extends StatelessWidget {
  final CouponStatus status;

  const PointEligibleWidget({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: status == CouponStatus.eligible || status == CouponStatus.active
            ? Get.theme.colorScheme.outlineVariant.withAlpha(50)
            : Get.theme.colorScheme.error.withAlpha(50),
        borderRadius: .circular(4),
      ),
      child: Text(
        status.name.tr,
        style: Get.textTheme.labelSmall?.copyWith(
          fontWeight: .w700,
          fontSize: FontSize.s10,
          color:
              status == CouponStatus.eligible || status == CouponStatus.active
              ? Get.theme.colorScheme.outlineVariant
              : Get.theme.colorScheme.error,
        ),
      ),
    );
  }
}

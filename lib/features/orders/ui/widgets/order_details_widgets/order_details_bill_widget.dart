import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/currency_extension.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailsBillWidget extends StatelessWidget {
  final num total;
  final num discount;
  final num deliveryCost;
  final num finalTotal;

  const OrderDetailsBillWidget({
    super.key,
    required this.total,
    required this.discount,
    required this.deliveryCost,
    required this.finalTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 14,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                AppStrings.totalAmountIncludingTax.tr,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontWeight: .w400,
                  fontSize: FontSize.s14,
                ),
              ),
            ),
            Text(
              total.formatCurrency,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w500,
                fontSize: FontSize.s14,
              ),
            ),
          ],
        ),
        if (discount != 0)
          Row(
            children: [
              Expanded(
                child: Text(
                  AppStrings.discountValue.tr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w400,
                    fontSize: FontSize.s14,
                    color: Get.theme.colorScheme.error,
                  ),
                ),
              ),
              Text(
                discount.formatCurrency,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontWeight: .w500,
                  fontSize: FontSize.s14,
                  color: Get.theme.colorScheme.error,
                ),
              ),
            ],
          ),
        if (deliveryCost != 0)
          Row(
            children: [
              Expanded(
                child: Text(
                  AppStrings.deliveryCost.tr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w400,
                    fontSize: FontSize.s14,
                  ),
                ),
              ),
              Text(
                deliveryCost.formatCurrency,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontWeight: .w500,
                  fontSize: FontSize.s14,
                ),
              ),
            ],
          ),
        Divider(color: Get.theme.colorScheme.secondary, height: 0),
        Row(
          children: [
            Expanded(
              child: Text(
                AppStrings.finalTotal.tr,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontWeight: .w700,
                  fontSize: FontSize.s16,
                ),
              ),
            ),
            Text(
              finalTotal.formatCurrency,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w500,
                fontSize: FontSize.s16,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

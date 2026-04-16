import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderSummaryWidget extends StatelessWidget {
  const OrderSummaryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(
            AppStrings.orderSummary.tr,
            style: Get.textTheme.labelSmall?.copyWith(
              fontWeight: .w400,
              fontSize: FontSize.s16,
            ),
          ),
          InkWell(
            onTap: () =>
                Get.until((route) => Get.currentRoute == AppRoutes.mainRoute),
            child: Container(
              padding: const .symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                border: .all(color: Get.theme.colorScheme.primaryContainer),
                borderRadius: .circular(20),
              ),
              child: Text(
                AppStrings.addMore.tr,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: FontSize.s12,
                  fontWeight: .w500,
                  color: Get.theme.colorScheme.primaryContainer,
                ),
              ),
            ),
          ),
        ],
      ),
    ).toSliver;
  }
}

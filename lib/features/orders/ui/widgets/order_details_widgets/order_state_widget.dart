import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/orders/controllers/order_details_controller.dart';
import 'package:dajajati/features/orders/data/enum/order_status_group.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderStateWidget extends GetView<OrderDetailsController> {
  const OrderStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .all(7),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: const .vertical(top: .circular(12)),
      ),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(
            AppStrings.orderDetails.tr,
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: FontSize.s16,
              fontWeight: .w400,
            ),
          ),
          Container(
            padding: const .symmetric(vertical: 4, horizontal: 8),
            decoration: BoxDecoration(
              color: Get.theme.cardColor,
              borderRadius: .circular(20),
              border: .all(color: Get.theme.colorScheme.tertiaryContainer),
            ),
            child: Text(
              controller.order.statusGroup.nameFromState.tr,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w500,
                fontSize: FontSize.s12,
                color: Get.theme.colorScheme.primaryContainer,
              ),
            ),
          ),
        ],
      ),
    ).toSliver;
  }
}

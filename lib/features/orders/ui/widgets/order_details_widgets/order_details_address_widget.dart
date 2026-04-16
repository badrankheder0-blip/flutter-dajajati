import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/date_time_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/orders/controllers/order_details_controller.dart';
import 'package:dajajati/features/orders/data/enum/order_status.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailsAddressWidget extends GetView<OrderDetailsController> {
  const OrderDetailsAddressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: controller.order.isPickup
          ? () {
              if (controller.order.status !=
                      OrderStatus.pendingFromCustomerCare &&
                  controller.order.status != OrderStatus.pendingFromCashier &&
                  controller.order.status != OrderStatus.rejected &&
                  controller.order.status != OrderStatus.delivered) {
                Get.toNamed(
                  AppRoutes.branchLocationRoute,
                  arguments: {
                    'name': controller.order.branch.name,
                    'lat': num.parse(
                      controller.order.branch.latitude,
                    ).toDouble(),
                    'lng': num.parse(
                      controller.order.branch.longitude,
                    ).toDouble(),
                  },
                );
              }
            }
          : null,
      child: Container(
        padding: const .all(16),
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: .circular(12),
          border: .all(color: Get.theme.colorScheme.tertiaryContainer),
        ),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 4,
          children: [
            Row(
              spacing: 4,
              children: [
                const AppIcon(icon: UiAssets.mapPoint),
                Flexible(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: controller.order.isPickup
                              ? '${AppStrings.branchAddress.tr}: '
                              : '${AppStrings.deliveryAddress.tr}: ',
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontSize: FontSize.s16,
                            fontWeight: .w400,
                          ),
                        ),
                        TextSpan(
                          text: controller.order.isPickup
                              ? controller.order.branch.address
                              : controller.order.userAddress.area,
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontSize: FontSize.s16,
                            fontWeight: .w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if(!controller.order.isPickup)
            Row(
              children: [
                Text(
                  controller.order.deliveredAt.isNotEmpty
                      ? '${AppStrings.deliverAt.tr}: '
                      : '${AppStrings.expectedDeliveryTime.tr}: ',
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s13,
                    fontWeight: .w500,
                  ),
                ),
                Text(
                  controller.order.deliveredAt.isNotEmpty
                      ? DateTime.parse(
                          controller.order.deliveredAt,
                        ).toLocal().formatForNotification
                      : DateTime.parse(controller.order.createdAt)
                            .toLocal()
                            .add(
                              controller.order.estimatedDeliveryTime
                                  .toInt()
                                  .minutes,
                            )
                            .getTime,
                  textDirection: .ltr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s13,
                    fontWeight: .w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ).toSliver;
  }
}

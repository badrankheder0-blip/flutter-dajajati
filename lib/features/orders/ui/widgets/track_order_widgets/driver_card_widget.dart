import 'package:dajajati/app/core/services/url_launcher_service.dart';
import 'package:dajajati/features/orders/controllers/track_order_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DriverCardWidget extends GetView<TrackOrderController> {
  const DriverCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Get.theme.colorScheme.primary,
            Get.theme.colorScheme.surfaceDim,
          ],
          stops: const [-.1, 1],
          begin: AlignmentDirectional.centerStart,
          end: AlignmentDirectional.centerEnd,
        ),
        borderRadius: .circular(100),
        boxShadow: [
          BoxShadow(
            color: Get.theme.shadowColor.withAlpha(25),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        spacing: 16,
        children: [
          Expanded(
            child: Column(
              spacing: 8,
              crossAxisAlignment: .start,
              children: [
                Text(
                  controller.order.delivery.deliveryBoyUser.name,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w700,
                    fontSize: FontSize.s16,
                  ),
                ),
                Text(
                  controller.order.delivery.deliveryBoyUser.countryCode +
                      controller.order.delivery.deliveryBoyUser.phoneNumber,
                  textDirection: .ltr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w400,
                    fontSize: FontSize.s12,
                    color: Get.theme.colorScheme.secondaryFixedDim,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () => UrlLauncherService.makePhoneCall(
              controller.order.delivery.deliveryBoyUser.countryCode +
                  controller.order.delivery.deliveryBoyUser.phoneNumber,
            ),
            child: Container(
              width: 42,
              height: 42,
              padding: const .all(8),
              decoration: BoxDecoration(
                shape: .circle,
                color: Get.theme.cardColor.withAlpha(25),
                boxShadow: [
                  BoxShadow(
                    color: Get.theme.shadowColor.withAlpha(16),
                    offset: const Offset(0, 4),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: const AppIcon(icon: UiAssets.phoneOutline),
            ),
          ),
        ],
      ),
    );
  }
}

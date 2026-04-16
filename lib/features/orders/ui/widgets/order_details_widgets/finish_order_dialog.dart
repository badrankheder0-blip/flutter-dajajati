import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/orders/controllers/order_details_controller.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FinishOrderDialog extends GetView<OrderDetailsController> {
  const FinishOrderDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisSize: .min,
              children: [
                8.verticalSpace,
                Text(
                  AppStrings.theOrderWasDeliveredSuccessfully.tr,
                  textAlign: .center,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w700,
                    fontSize: FontSize.s20,
                  ),
                ),
                Text(
                  '#${controller.order.id}',
                  textAlign: .center,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w700,
                    fontSize: FontSize.s16,
                    color: Get.theme.colorScheme.onTertiary,
                  ),
                ),
                15.verticalSpace,
                Text(
                  AppStrings.weWishYouADeliciousMeal.tr,
                  textAlign: .center,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w700,
                    fontSize: FontSize.s16,
                  ),
                ),
                Text(
                  AppStrings.rateTheOrderToProvideBetterService.tr,
                  textAlign: .center,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w400,
                    fontSize: FontSize.s16,
                    color: Get.theme.colorScheme.scrim,
                  ),
                ),
                15.verticalSpace,
                ElevatedButton(
                  onPressed: () {
                    Get.back();
                    Get.toNamed(
                      AppRoutes.rateOrderRoute,
                      arguments: controller.order.id,
                    );
                  },
                  child: Text(AppStrings.rate.tr),
                ),
              ],
            ),
          ),
          PositionedDirectional(
            top: 0,
            start: -5,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Get.back(result: false),
            ),
          ),
        ],
      ),
    );
  }
}

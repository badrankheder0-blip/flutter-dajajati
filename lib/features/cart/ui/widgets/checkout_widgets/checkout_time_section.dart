import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/cart/controllers/checkout_controller.dart';
import 'package:dajajati/ui/configs.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'checkout_date_time_item.dart';
import 'checkout_header_container.dart';
import 'checkout_time_buttons.dart';

class CheckoutTimeSection extends GetView<CheckoutController> {
  const CheckoutTimeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: .start,
        children: [
          CheckoutHeaderContainer(title: AppStrings.setDeliveryTime.tr),
          13.verticalSpace,
          const CheckoutTimeButtons(),
          13.verticalSpace,
          AnimatedCrossFade(
            firstChild: Padding(
              padding: const .symmetric(horizontal: 18),
              child: Text(
                AppStrings.yourOrderWillTakeXMinutesToPrepare.trParams({
                  'value': controller
                      .cartController
                      .selectedBranch!
                      .congestionExtraMinutes
                      .toStringAsFixed(0),
                }),
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: FontSize.s14,
                  fontWeight: .w400,
                  color: Get.theme.colorScheme.tertiaryFixedDim,
                ),
              ),
            ),
            secondChild: Padding(
              padding: const .symmetric(horizontal: 18),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    AppStrings.scheduleAPickupTime.tr,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s14,
                      fontWeight: .w400,
                      color: Get.theme.colorScheme.tertiaryFixedDim,
                    ),
                  ),
                  17.verticalSpace,
                  Row(
                    spacing: 24,
                    children: [
                      CheckoutDateTimeItem(
                        icon: UiAssets.calendar2,
                        text: controller.dateValue,
                        onTap: () => Configs.onTapDate(
                          context,
                          controller: controller.dateController,
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(const Duration(days: 7)),
                        ),
                      ),
                      CheckoutDateTimeItem(
                        icon: UiAssets.clock,
                        text: controller.timeValue,
                        onTap: () => Configs.onTapTime(
                          context,
                          controller: controller.timeController,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            crossFadeState: controller.timeReceiptValue == AppStrings.atPresent
                ? .showFirst
                : .showSecond,
            duration: 200.milliseconds,
          ),
          16.verticalSpace,
        ],
      ),
    );
  }
}

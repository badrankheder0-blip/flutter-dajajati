import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/orders/controllers/rate_order_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rate/rate.dart';

class RateOrderPage extends GetView<RateOrderController> {
  const RateOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.rateOrder.tr),
      body: SingleChildScrollView(
        padding: const .symmetric(horizontal: 24, vertical: 18),
        child: Column(
          children: [
            Text(
              AppStrings.rateYourMealAndDeliveryExperience.tr,
              style: Get.textTheme.labelSmall?.copyWith(
                fontSize: FontSize.s16,
                fontWeight: .w400,
                shadows: getFontShadow(),
              ),
            ),
            50.verticalSpace,
            const AppIcon(icon: UiAssets.dajajatiRate),
            30.verticalSpace,
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                AppStrings.rateTheMeal.tr,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: FontSize.s16,
                  fontWeight: .w400,
                  shadows: getFontShadow(),
                ),
              ),
            ),
            12.verticalSpace,
            Rate(
              allowHalf: false,
              allowClear: true,
              initialValue: 3,
              readOnly: false,
              iconBuilder: (value, index) {
                return AppIcon(
                  icon: value > index ? UiAssets.starColored : UiAssets.star,
                );
              },
              onChange: (value) => controller.mealRating = value,
            ),
            21.verticalSpace,
            if (!controller.orderController.order.isPickup) ...[
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  AppStrings.rateDeliveryService.tr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s16,
                    fontWeight: .w400,
                    shadows: getFontShadow(),
                  ),
                ),
              ),
              12.verticalSpace,
              Rate(
                allowHalf: false,
                allowClear: true,
                initialValue: 3,
                readOnly: false,
                iconBuilder: (value, index) {
                  return AppIcon(
                    icon: value > index ? UiAssets.starColored : UiAssets.star,
                  );
                },
                onChange: (value) => controller.deliveryRating = value,
              ),
              23.verticalSpace,
            ],
            TextFormField(
              minLines: 6,
              maxLines: 6,
              controller: controller.commentController,
              decoration: InputDecoration(
                hintText: AppStrings.writeYourOpinionOptional.tr,
              ),
            ),
            50.verticalSpace,
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: Obx(
                    () => ElevatedButton(
                      onPressed: controller.rateOrder,
                      child: controller.loadingRate
                          ? const CupertinoActivityIndicator()
                          : Text(AppStrings.rate.tr),
                    ),
                  ),
                ),
                Expanded(
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: const WidgetStatePropertyAll(
                        Colors.transparent,
                      ),
                      foregroundColor: WidgetStatePropertyAll(
                        Get.theme.colorScheme.onSurface.withAlpha(100),
                      ),
                    ),
                    onPressed: Get.back,
                    child: Text(AppStrings.generalSkip.tr),
                  ),
                ),
              ],
            ),
            30.verticalSpace,
          ],
        ),
      ),
    );
  }

  List<Shadow> getFontShadow() {
    return [
      Shadow(
        color: Get.theme.colorScheme.tertiaryContainer,
        offset: const Offset(0, 4),
        blurRadius: 10,
      ),
    ];
  }
}

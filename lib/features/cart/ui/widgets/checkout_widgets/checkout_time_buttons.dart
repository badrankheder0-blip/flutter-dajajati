import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/cart/controllers/checkout_controller.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutTimeButtons extends GetView<CheckoutController> {
  const CheckoutTimeButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 10, vertical: 6),
      margin: const .symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Get.theme.inputDecorationTheme.fillColor,
        borderRadius: .circular(8),
      ),
      child: Obx(
        () => Stack(
          alignment: .center,
          children: [
            AnimatedAlign(
              duration: 200.milliseconds,
              alignment: controller.timeReceiptValue == AppStrings.atPresent
                  ? AlignmentDirectional.centerStart
                  : AlignmentDirectional.centerEnd,
              child: Container(
                width: .5.w(context) - 20,
                height: 46,
                decoration: BoxDecoration(
                  color: Get.theme.colorScheme.primary,
                  borderRadius: .circular(9),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => controller.onChangeTimeReceiptValue(
                      AppStrings.atPresent,
                    ),
                    splashColor: Colors.transparent,
                    child: Padding(
                      padding: const .symmetric(vertical: 18, horizontal: 10),
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: 200.milliseconds,
                          style: Get.textTheme.labelSmall!.copyWith(
                            fontWeight: .w700,
                            fontSize: FontSize.s14,
                            color:
                                controller.timeReceiptValue ==
                                    AppStrings.atPresent
                                ? null
                                : Get.theme.colorScheme.tertiaryFixedDim,
                          ),
                          child: Text(AppStrings.atPresent.tr),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => controller.onChangeTimeReceiptValue(
                      AppStrings.specificTime,
                    ),
                    splashColor: Colors.transparent,
                    child: Padding(
                      padding: const .symmetric(vertical: 18, horizontal: 10),
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: 200.milliseconds,
                          style: Get.textTheme.labelSmall!.copyWith(
                            fontWeight: .w700,
                            fontSize: FontSize.s14,
                            color:
                                controller.timeReceiptValue !=
                                    AppStrings.atPresent
                                ? null
                                : Get.theme.colorScheme.tertiaryFixedDim,
                          ),
                          child: Text(AppStrings.specificTime.tr),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

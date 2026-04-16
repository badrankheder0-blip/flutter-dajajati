import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/cart/controllers/checkout_controller.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'checkout_header_container.dart';

class DiscountSection extends GetView<CheckoutController> {
  const DiscountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CheckoutHeaderContainer(
          title: AppStrings.addTheDiscountCodeIfAvailable.tr,
        ),
        24.verticalSpace,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Obx(
            () => Row(
              spacing: 17,
              children: [
                Expanded(
                  child: Stack(
                    clipBehavior: .none,
                    children: [
                      TextFormField(
                        controller: controller.couponController,
                        readOnly: controller.selectedCoupon != null,
                        onTapUpOutside: (event) =>
                            FocusScope.of(context).unfocus(),
                        decoration: InputDecoration(
                          filled: false,
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Image.asset(
                              UiAssets.discountIcon,
                              width: 30,
                              height: 30,
                            ),
                          ),
                          hintText: AppStrings.discountCode.tr,
                          hintStyle: Get.textTheme.labelSmall?.copyWith(
                            fontSize: FontSize.s12,
                            fontWeight: .w700,
                            color: Get.theme.colorScheme.tertiaryFixedDim,
                          ),
                          suffixIcon: controller.selectedCoupon == null
                              ? null
                              : Row(
                                  mainAxisSize: .min,
                                  children: [
                                    Icon(
                                      Icons.check_circle_outline,
                                      color:
                                          Get.theme.colorScheme.outlineVariant,
                                      size: 16,
                                    ),
                                    2.horizontalSpace,
                                    Text(
                                      controller.selectedCoupon?.code ?? '',
                                      style: Get.textTheme.labelSmall?.copyWith(
                                        fontWeight: .w500,
                                        fontSize: FontSize.s12,
                                      ),
                                    ),
                                    11.horizontalSpace,
                                  ],
                                ),
                        ),
                      ),
                      if (controller.selectedCoupon != null)
                        PositionedDirectional(
                          end: -10,
                          top: -15,
                          child: InkWell(
                            onTap: controller.onClearCoupon,
                            child: Container(
                              width: 29,
                              height: 29,
                              decoration: BoxDecoration(
                                color: Get.theme.cardColor,
                                borderRadius: .circular(3),
                              ),
                              child: const Icon(Icons.close),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (controller.selectedCoupon == null)
                  InkWell(
                    onTap: controller.onApplyCoupon,
                    child: Container(
                      padding: const .symmetric(horizontal: 12, vertical: 17),
                      decoration: BoxDecoration(
                        color: Get.theme.inputDecorationTheme.fillColor,
                        borderRadius: .circular(8),
                      ),
                      child: controller.loadingCheckCoupon
                          ? const CupertinoActivityIndicator()
                          : Text(
                              AppStrings.accept.tr,
                              style: Get.textTheme.labelSmall?.copyWith(
                                fontSize: FontSize.s12,
                                fontWeight: .w700,
                              ),
                            ),
                    ),
                  )
                else
                  1.horizontalSpace,
              ],
            ),
          ),
        ),
        26.verticalSpace,
      ],
    );
  }
}

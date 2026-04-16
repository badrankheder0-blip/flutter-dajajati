import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/currency_extension.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/features/cart/ui/widgets/cart_widgets/cart_upsell_bottom_sheet.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartTotalAndButton extends GetView<CartController> {
  const CartTotalAndButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: 1.w(context),
        margin: const .symmetric(vertical: 10, horizontal: 9),
        padding: const .symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: .circular(12),
          boxShadow: [
            BoxShadow(
              color: Get.theme.shadowColor.withAlpha(50),
              offset: const Offset(0, 6),
              blurRadius: 20,
            ),
          ],
        ),
        child: Row(
          spacing: 10,
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => Get.bottomSheet(
                  const CartUpsellBottomSheet(),
                  isDismissible: false,
                  enableDrag: false,
                  isScrollControlled: true,
                  barrierColor: Get.theme.colorScheme.secondary.withAlpha(100),
                ),
                child: Text(AppStrings.continueOrder.tr),
              ),
            ),
            Obx(
              () => Text(
                controller.getTotal().formatCurrency,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontWeight: .w700,
                  fontSize: FontSize.s22,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

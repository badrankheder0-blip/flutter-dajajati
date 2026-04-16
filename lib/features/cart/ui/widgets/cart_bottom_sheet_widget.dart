
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/currency_extension.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartBottomSheetWidget extends GetView<CartController> {
  const CartBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      // bottom: false,
      // minimum: .only(bottom: Platform.isIOS ? 20 : 12),
      child: InkWell(
        onTap: () => Get.toNamed(AppRoutes.cartRoute),
        child: Container(
          padding: const .all(12),
          margin: const .all(11),
          decoration: BoxDecoration(
            color: Get.theme.cardColor,
            borderRadius: .circular(12),
          ),
          child: Container(
            padding: const .symmetric(vertical: 7, horizontal: 17),
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.primary,
              borderRadius: .circular(28),
            ),
            child: Row(
              spacing: 20,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  alignment: .center,
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.onSurface.withValues(
                      alpha: .33,
                    ),
                    shape: .circle,
                  ),
                  child: Text(
                    '${controller.products.length}',
                    style: Get.textTheme.titleSmall?.copyWith(
                      fontSize: FontSize.s22,
                      fontWeight: .w400,
                      color: Get.theme.colorScheme.onPrimary,
                      height: 2,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    AppStrings.viewCart.tr,
                    style: Get.textTheme.titleSmall?.copyWith(
                      fontWeight: .w700,
                      fontSize: FontSize.s14,
                    ),
                  ),
                ),
                Text(
                  num.parse(controller.cart.totals.total).formatCurrency,
                  style: Get.textTheme.titleSmall?.copyWith(
                    fontWeight: .w700,
                    fontSize: FontSize.s14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

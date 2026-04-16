import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/currency_extension.dart';
import 'package:dajajati/features/home/controllers/product_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductInfoWidget extends GetView<ProductController> {
  const ProductInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 13),
      child: Row(
        crossAxisAlignment: .start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: 15,
              children: [
                Text(
                  controller.product.name,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s22,
                    fontWeight: .w700,
                  ),
                ),
                Text(
                  controller.product.description,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s16,
                    fontWeight: .w500,
                    color: Get.theme.colorScheme.secondaryContainer,
                  ),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: controller.product.price.formatCurrency,
                        style: Get.textTheme.labelSmall?.copyWith(
                          fontWeight: .w400,
                          fontSize: FontSize.s22,
                          color: Get.theme.colorScheme.primaryContainer,
                        ),
                      ),
                      if (controller.product.oldPrice !=
                              controller.product.price &&
                          controller.product.oldPrice != 0)
                        TextSpan(
                          text: controller.product.oldPrice.formatCurrency,
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontSize: FontSize.s20,
                            fontWeight: .w400,
                            color: Get.theme.colorScheme.tertiaryFixedDim,
                            decoration: .lineThrough,
                            decorationColor:
                                Get.theme.colorScheme.tertiaryFixedDim,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (controller.product.points != 0)
            Container(
              padding: const .symmetric(vertical: 5, horizontal: 7),
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.primary.withAlpha(38),
                borderRadius: .circular(4),
                boxShadow: [
                  BoxShadow(
                    color: Get.theme.colorScheme.primary.withAlpha(38),
                    blurRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                spacing: 3,
                children: [
                  const AppIcon(icon: UiAssets.pointGift),
                  Text(
                    '${controller.product.points} ${AppStrings.point.tr}',
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontWeight: .w500,
                      fontSize: FontSize.s12,
                      color: Get.theme.colorScheme.onTertiary,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

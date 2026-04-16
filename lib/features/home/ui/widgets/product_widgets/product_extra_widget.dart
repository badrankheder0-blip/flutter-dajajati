import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/currency_extension.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/product_controller.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'product_extra_item.dart';

class ProductExtraWidget extends GetView<ProductController> {
  const ProductExtraWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 1.w(context),
          padding: const .all(7),
          decoration: BoxDecoration(
            color: Get.theme.inputDecorationTheme.fillColor,
          ),
          child: Text(
            '${AppStrings.chooseTheExtraAddOns.tr} :',
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: FontSize.s15,
              fontWeight: .w500,
            ),
          ),
        ),
        11.verticalSpace,
        ...List.generate(controller.product.productOptions.length, (index) {
          final item = controller.product.productOptions[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: .start,
              spacing: 10,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '${item.name} :',
                          style: Get.textTheme.titleSmall?.copyWith(
                            fontSize: FontSize.s16,
                            fontWeight: .w700,
                          ),
                        ),
                        if (item.required)
                          WidgetSpan(
                            child: Icon(
                              Icons.emergency,
                              color: Get.theme.colorScheme.error,
                              size: 16,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                ...List.generate(item.choices.length, (index) {
                  final choice = item.choices[index];
                  return Obx(
                    () => ProductExtraItem(
                      title: choice.name,
                      price: choice.priceModifier != '0'
                          ? num.tryParse(choice.priceModifier)?.formatCurrency
                          : null,
                      isSelected: controller.selectedOptions.values.any(
                        (list) => list.any((item) => item.id == choice.id),
                      ),
                      onTap: () => controller.toggleSelectedOption(
                        option: item,
                        choice: choice,
                      ),
                    ),
                  );
                }),
              ],
            ),
          );
        }),
      ],
    );
  }
}

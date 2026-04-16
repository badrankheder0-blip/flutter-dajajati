import 'package:dajajati/app/core/utils/extensions/currency_extension.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/cart/domain/entities/cart_entity.dart';
import 'package:dajajati/features/home/ui/widgets/product_widgets/product_qty_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_image.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartProductItem extends StatelessWidget {
  final CartItemEntity item;
  final void Function()? onTapIncrease;
  final void Function()? onTapDecrease;

  const CartProductItem({
    super.key,
    required this.item,
    this.onTapIncrease,
    this.onTapDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .all(8),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: .circular(12),
        boxShadow: [
          BoxShadow(
            color: Get.theme.shadowColor.withAlpha(25),
            offset: const Offset(0, 6),
            blurRadius: 20,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            crossAxisAlignment: .start,
            spacing: 12,
            children: [
              AppImage(
                image: item.productImage,
                radius: 8,
                width: 75,
                height: 75,
                fit: .cover,
              ),
              Flexible(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      item.productName,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s12,
                        fontWeight: .w500,
                      ),
                    ),
                    Text(
                      (num.tryParse(item.originalUnitPrice) ?? 0)
                          .formatCurrency,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s16,
                        fontWeight: .w500,
                        color: Get.theme.colorScheme.primaryContainer,
                      ),
                    ),
                    8.verticalSpace,
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: ProductQtyWidget(
                        iconSize: 26,
                        textSize: FontSize.s18,
                        qty: item.quantity,
                        onTapIncrease: onTapIncrease,
                        onTapDecrease: onTapDecrease,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // if (item.selectedOption.isNotEmpty) const Divider(height: 24),
          // ...item.selectedOption.map(
          //   (e) => RichText(
          //     text: TextSpan(
          //       children: [
          //         TextSpan(
          //           text: '${e.name} :  ',
          //           style: Get.textTheme.labelSmall?.copyWith(
          //             fontSize: FontSize.s12,
          //             fontWeight: .w400,
          //           ),
          //         ),
          //         TextSpan(
          //           text: '${e.choices.map((e) => e.name).join(',')}  ',
          //           style: Get.textTheme.labelSmall?.copyWith(
          //             fontSize: FontSize.s12,
          //             fontWeight: .w400,
          //           ),
          //         ),
          //         TextSpan(
          //           text: e.choices
          //               .map(
          //                 (e) => e.priceModifier != '0'
          //                     ? num.tryParse(e.priceModifier)?.formatCurrency
          //                     : null,
          //               )
          //               .whereType<String>()
          //               .join(','),
          //           style: Get.textTheme.labelSmall?.copyWith(
          //             fontSize: FontSize.s12,
          //             fontWeight: .w500,
          //             color: Get.theme.colorScheme.primaryContainer,
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}

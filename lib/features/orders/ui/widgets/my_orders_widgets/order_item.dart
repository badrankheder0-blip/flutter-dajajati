import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/currency_extension.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/data/enum/ordering_process.dart';
import 'package:dajajati/features/orders/data/enum/order_status_group.dart';
import 'package:dajajati/features/orders/domain/entities/order_entity.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'stacked_image_cards.dart';

class OrderItem extends StatelessWidget {
  final OrderEntity item;

  const OrderItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed(AppRoutes.orderDetailsRoute, arguments: item.id),
      child: Container(
        width: 1.w(context),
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
        child: Row(
          spacing: 12,
          children: [
            StackedImageCards(
              images: item.items.length <= 3
                  ? item.items.map((e) => e.productImageUrl).toList()
                  : List.generate(
                      3,
                      (index) => item.items[index].productImageUrl,
                    ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '${AppStrings.orderNumber.tr}: ',
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontWeight: .w400,
                            fontSize: FontSize.s12,
                          ),
                        ),
                        TextSpan(
                          text: '#${item.id}',
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontWeight: .w500,
                            fontSize: FontSize.s12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '${AppStrings.orderStatus.tr}: ',
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontWeight: .w400,
                            fontSize: FontSize.s12,
                          ),
                        ),
                        TextSpan(
                          text: item.isPickup
                              ? OrderingProcess.receive.name.tr
                              : OrderingProcess.delivery.name.tr,
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontWeight: .w500,
                            fontSize: FontSize.s12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    item.totalAmountWithDeliveryFee.formatCurrency,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontWeight: .w500,
                      fontSize: FontSize.s16,
                      color: Get.theme.colorScheme.primaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const .symmetric(vertical: 4, horizontal: 8),
              decoration: BoxDecoration(
                color: Get.theme.cardColor,
                borderRadius: .circular(20),
                border: Border.all(
                  color: Get.theme.colorScheme.tertiaryContainer,
                  strokeAlign: BorderSide.strokeAlignInside,
                ),
              ),
              child: Text(
                item.statusGroup.nameFromState.tr,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: FontSize.s12,
                  fontWeight: .w500,
                  color: Get.theme.colorScheme.primaryContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

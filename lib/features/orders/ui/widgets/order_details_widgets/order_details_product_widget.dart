import 'package:dajajati/app/core/utils/extensions/currency_extension.dart';
import 'package:dajajati/features/orders/domain/entities/order_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_image.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailsProductWidget extends StatelessWidget {
  final OrderProductEntity item;
  final bool isFirst;

  const OrderDetailsProductWidget({
    super.key,
    required this.item,
    this.isFirst = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .all(8),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: isFirst
            ? const .vertical(bottom: .circular(12))
            : .circular(12),
        boxShadow: [
          BoxShadow(
            color: Get.theme.shadowColor.withAlpha(25),
            offset: const Offset(0, 6),
            blurRadius: 20,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: .start,
            spacing: 12,
            children: [
              AppImage(
                image: item.productImageUrl,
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
                      item.product.name,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s12,
                        fontWeight: .w500,
                      ),
                    ),
                    Text(
                      item.product.price.formatCurrency,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s16,
                        fontWeight: .w500,
                        color: Get.theme.colorScheme.primaryContainer,
                      ),
                    ),
                    Text(
                      'Qty: ${item.quantity}',
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s16,
                        fontWeight: .w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (item.selectedOptions.isNotEmpty) const Divider(height: 24),
          ...item.selectedOptions.map(
            (e) => Row(
              crossAxisAlignment: .start,
              spacing: 12,
              children: [
                Text(
                  '${e.optionName}: ${e.choiceName}',
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s12,
                    fontWeight: .w400,
                  ),
                ),
                if (e.priceModifier != 0)
                  Text(
                    e.priceModifier.formatCurrency,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s12,
                      fontWeight: .w500,
                      color: Get.theme.colorScheme.primaryContainer,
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

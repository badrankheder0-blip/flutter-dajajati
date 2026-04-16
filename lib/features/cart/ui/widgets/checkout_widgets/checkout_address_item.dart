import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutAddressItem extends StatelessWidget {
  final String name;
  final String area;

  const CheckoutAddressItem({
    super.key,
    required this.name,
    required this.area,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .all(4),
      margin: const .symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: .circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const .symmetric(horizontal: 8, vertical: 6),
              child: Column(
                spacing: 4,
                crossAxisAlignment: .start,
                children: [
                  Text(
                    name,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontWeight: .w700,
                      fontSize: FontSize.s12,
                    ),
                  ),
                  Text(
                    area,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s14,
                      fontWeight: .w400,
                      color: Get.theme.colorScheme.tertiaryFixedDim,
                    ),
                  ),
                ],
              ),
            ),
          ),
          ClipRRect(
            borderRadius: .circular(8),
            child: Image.asset(
              UiAssets.checkoutMap,
              width: 96,
              height: 80,
              fit: .cover,
            ),
          ),
        ],
      ),
    );
  }
}

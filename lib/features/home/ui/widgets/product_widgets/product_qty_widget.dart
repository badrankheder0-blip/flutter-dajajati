import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductQtyWidget extends StatelessWidget {
  final double iconSize;
  final double textSize;
  final int qty;
  final void Function()? onTapIncrease;
  final void Function()? onTapDecrease;

  const ProductQtyWidget({
    super.key,
    this.iconSize = 40,
    this.textSize = FontSize.s22,
    required this.qty,
    this.onTapIncrease,
    this.onTapDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      mainAxisSize: .min,
      children: [
        InkWell(
          onTap: onTapIncrease,
          child: Container(
            width: iconSize,
            height: iconSize,
            decoration: BoxDecoration(
              shape: .circle,
              border: Border.all(
                color: Get.theme.colorScheme.tertiaryContainer,
              ),
            ),
            child: const Icon(Icons.add),
          ),
        ),
        Text(
          qty.toString(),
          style: Get.textTheme.labelSmall?.copyWith(
            fontWeight: .w400,
            fontSize: textSize,
          ),
        ),
        InkWell(
          onTap: onTapDecrease,
          child: Container(
            width: iconSize,
            height: iconSize,
            decoration: BoxDecoration(
              shape: .circle,
              border: Border.all(
                color: Get.theme.colorScheme.tertiaryContainer,
              ),
            ),
            child: const Icon(Icons.remove),
          ),
        ),
      ],
    );
  }
}

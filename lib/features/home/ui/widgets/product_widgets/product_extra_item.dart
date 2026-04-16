import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductExtraItem extends StatelessWidget {
  final String title;
  final String? price;
  final bool isSelected;
  final void Function()? onTap;

  const ProductExtraItem({
    super.key,
    required this.title,
    this.isSelected = false,
    this.onTap,
    this.price,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            Row(
              spacing: 6,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontWeight: .w400,
                      fontSize: FontSize.s16,
                    ),
                  ),
                ),
                if (price != null)
                  Text(
                    price!,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontWeight: .w500,
                      fontSize: FontSize.s16,
                      color: Get.theme.colorScheme.primaryContainer,
                    ),
                  ),
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Checkbox(value: isSelected, onChanged: (value) {}),
                ),
              ],
            ),
            const Divider(height: 22),
          ],
        ),
      ),
    );
  }
}

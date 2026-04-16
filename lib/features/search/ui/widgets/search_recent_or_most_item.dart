import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchRecentOrMostItem extends StatelessWidget {
  final String icon;
  final ProductEntity item;
  final void Function(ProductEntity item) onTap;

  const SearchRecentOrMostItem({
    super.key,
    required this.icon,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(item),
      child: Container(
        padding: const .all(8),
        decoration: BoxDecoration(
          color: Get.theme.inputDecorationTheme.fillColor?.withAlpha(13),
          borderRadius: .circular(8),
        ),
        child: Row(
          spacing: 5,
          mainAxisSize: .min,
          children: [
            SizedBox(width: 16, height: 16, child: AppIcon(icon: icon)),
            Text(
              item.name,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w400,
                fontSize: FontSize.s12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

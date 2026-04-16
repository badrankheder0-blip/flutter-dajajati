import 'package:dajajati/features/home/domain/entities/category_entity.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryItem extends StatelessWidget {
  final bool isSelected;
  final void Function()? onTap;
  final CategoryEntity item;

  const CategoryItem({
    super.key,
    this.isSelected = false,
    this.onTap,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      child: Container(
        width: 80,
        height: 66,
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.primary.withAlpha(25),
          borderRadius: .circular(8),
          border: !isSelected
              ? null
              : Border.all(
                  color: Get.theme.colorScheme.primaryContainer,
                  strokeAlign: BorderSide.strokeAlignInside,
                ),
        ),
        child: Column(
          mainAxisAlignment: .center,
          spacing: 4,
          children: [
            Image.asset(
              UiAssets.cat(item.id),
              width: 35,
              height: 35,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.info_outline,
                color: Get.theme.colorScheme.onSurface,
              ),
            ),
            Text(
              item.name,
              textAlign: .center,
              maxLines: 1,
              overflow: .ellipsis,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w500,
                fontSize: FontSize.s10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

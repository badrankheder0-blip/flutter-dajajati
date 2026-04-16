import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/currency_extension.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/data/enum/product_status.dart';
import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/buttons/favorite_button.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_image.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductItem extends StatelessWidget {
  final ProductEntity item;
  final bool cancelFavorite;

  const ProductItem({
    super.key,
    required this.item,
    this.cancelFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed(
        AppRoutes.productRoute,
        arguments: {'id': item.id, 'isOffer': item.isOffer},
      ),
      child: Container(
        width: 160.5,
        padding: const .all(8),
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: .circular(12),
          boxShadow: [
            BoxShadow(
              color: Get.theme.shadowColor.withAlpha(15),
              offset: const Offset(0, 4),
              blurRadius: 6,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Stack(
              children: [
                Hero(
                  tag: 'image',
                  child: ClipRRect(
                    borderRadius: .circular(10),
                    child: ColorFiltered(
                      colorFilter: item.status == ProductStatus.active
                          ? const ColorFilter.mode(
                              Colors.transparent,
                              BlendMode.multiply,
                            )
                          : const ColorFilter.matrix(<double>[
                              0.2126,
                              0.7152,
                              0.0722,
                              0,
                              0,
                              0.2126,
                              0.7152,
                              0.0722,
                              0,
                              0,
                              0.2126,
                              0.7152,
                              0.0722,
                              0,
                              0,
                              0,
                              0,
                              0,
                              1,
                              0,
                            ]),
                      child: AppImage(
                        image: item.imageUrl,
                        width: 1.w(context),
                        height: 100,
                        fit: .cover,
                      ),
                    ),
                  ),
                ),
                if (!cancelFavorite)
                  PositionedDirectional(
                    top: 6,
                    start: 5,
                    child: FavoriteButton(
                      inWishlist: item.inWishlist,
                      id: item.id,
                    ),
                  ),
              ],
            ),
            5.verticalSpace,
            Text(
              item.name,
              maxLines: 1,
              overflow: .ellipsis,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w500,
                fontSize: FontSize.s12,
              ),
            ),
            8.verticalSpace,
            Text(
              item.description,
              maxLines: 1,
              overflow: .ellipsis,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w500,
                fontSize: FontSize.s8,
                color: Get.theme.disabledColor,
              ),
            ),
            8.verticalSpace,
            Row(
              spacing: 3,
              children: [
                const SizedBox(
                  width: 9,
                  height: 10.5,
                  child: AppIcon(icon: UiAssets.chickenLogo),
                ),
                Flexible(
                  child: Text(
                    item.budgetBranches.isEmpty
                        ? AppStrings.availableInAllBranches.tr
                        : item.budgetBranches
                              .map((e) => e.name)
                              .toList()
                              .join(','),
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s8,
                      fontWeight: .w400,
                    ),
                  ),
                ),
              ],
            ),
            9.verticalSpace,
            Row(
              spacing: 8,
              children: [
                Text(
                  item.price.formatCurrency,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s13,
                    fontWeight: .w400,
                    color: Get.theme.colorScheme.primaryContainer,
                  ),
                ),
                if (item.oldPrice != item.price && item.oldPrice != 0)
                  Flexible(
                    child: Text(
                      item.oldPrice.formatCurrency,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s11,
                        fontWeight: .w400,
                        color: Get.theme.colorScheme.tertiaryFixedDim,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: Get.theme.colorScheme.tertiaryFixedDim,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

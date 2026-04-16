import 'package:dajajati/app/core/utils/extensions/currency_extension.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/data/enum/product_status.dart';
import 'package:dajajati/features/home/domain/entities/product_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_image.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BranchCategoryProductsWidget extends StatelessWidget {
  final String title;
  final List<ProductEntity> values;

  const BranchCategoryProductsWidget({
    super.key,
    required this.title,
    required this.values,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 1.w(context),
          margin: const .symmetric(vertical: 16),
          padding: const .symmetric(vertical: 2, horizontal: 8),
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.primaryFixedDim,
          ),
          child: Text(
            title,
            style: Get.textTheme.labelSmall?.copyWith(
              fontWeight: .w700,
              fontSize: FontSize.s12,
            ),
          ),
        ),
        ...List.generate(values.length, (index) {
          final item = values[index];
          return InkWell(
            onTap: () => Get.toNamed(
              AppRoutes.productRoute,
              arguments: {'id': item.id, 'isOffer': false},
            ),
            splashColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: Padding(
              padding: index == values.length - 1
                  ? const .symmetric(horizontal: 20)
                  : const .only(bottom: 15, right: 20, left: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          item.name,
                          maxLines: 2,
                          overflow: .ellipsis,
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontSize: FontSize.s16,
                            fontWeight: .w400,
                          ),
                        ),
                        4.verticalSpace,
                        Text(
                          item.description,
                          maxLines: 2,
                          overflow: .ellipsis,
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontSize: FontSize.s12,
                            fontWeight: .w400,
                            color: Get.theme.colorScheme.tertiaryFixedDim,
                          ),
                        ),
                        10.verticalSpace,
                        Row(
                          spacing: 8,
                          children: [
                            Text(
                              item.price.formatCurrency,
                              style: Get.textTheme.labelSmall?.copyWith(
                                fontSize: FontSize.s14,
                                fontWeight: .w400,
                                color: Get.theme.colorScheme.primaryContainer,
                              ),
                            ),
                            if (item.oldPrice != item.price &&
                                item.oldPrice != 0)
                              Flexible(
                                child: Text(
                                  item.oldPrice.formatCurrency,
                                  maxLines: 1,
                                  overflow: .ellipsis,
                                  style: Get.textTheme.labelSmall?.copyWith(
                                    fontSize: FontSize.s12,
                                    fontWeight: .w400,
                                    color:
                                        Get.theme.colorScheme.tertiaryFixedDim,
                                    decoration: TextDecoration.lineThrough,
                                    decorationColor:
                                        Get.theme.colorScheme.tertiaryFixedDim,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  ColorFiltered(
                    colorFilter:
                    item.status == ProductStatus.active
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
                      radius: 12,
                      width: 96,
                      height: 96,
                      fit: .cover,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

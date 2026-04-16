import 'dart:ui';

import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/cart/controllers/cart_upsell_controller.dart';
import 'package:dajajati/features/cart/data/mapper/cart_mapper.dart';
import 'package:dajajati/features/cart/data/models/cart_model.dart';
import 'package:dajajati/features/cart/domain/entities/cart_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'cart_product_item.dart';

class CartUpsellBottomSheet extends GetView<CartUpsellController> {
  const CartUpsellBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: PopScope(
        canPop: false,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 5,
            sigmaY: 5,
            tileMode: TileMode.mirror,
          ),
          enabled: true,
          blendMode: BlendMode.srcIn,
          child: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    const Expanded(child: SizedBox.shrink()),
                    InkWell(
                      onTap: () => Get.back(),
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Get.theme.colorScheme.outline,
                          shape: .circle,
                          boxShadow: [
                            BoxShadow(
                              color: Get.theme.cardColor.withAlpha(64),
                              offset: const Offset(0, 4),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.close, size: 28),
                      ),
                    ),
                    28.verticalSpace,
                  ],
                ),
              ),
              Container(
                width: 1.w(context),
                padding: const .symmetric(vertical: (18)),
                decoration: BoxDecoration(
                  color: Get.theme.scaffoldBackgroundColor,
                  borderRadius: const .vertical(top: .circular(12)),
                ),
                constraints: BoxConstraints(maxHeight: .8.h(context)),
                child: RefreshIndicator(
                  onRefresh: controller.getUpsellProducts,
                  child: Obx(
                    () => CustomScrollView(
                      shrinkWrap: true,
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18.0),
                          child: Column(
                            spacing: 12,
                            children: [
                              Text(
                                AppStrings.upsellTitle.tr,
                                style: Get.textTheme.labelSmall?.copyWith(
                                  fontSize: FontSize.s16,
                                  fontWeight: .w700,
                                ),
                              ),
                              Text(
                                AppStrings.upsellDescription.tr,
                                textAlign: .center,
                                style: Get.textTheme.labelSmall?.copyWith(
                                  fontSize: FontSize.s14,
                                  fontWeight: .w500,
                                  color: Get.theme.colorScheme.secondaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ).toSliver,
                        20.verticalSpace.toSliver,
                        if (controller.loadingUpsell)
                          const SliverFillRemaining(
                            child: Center(
                              child: LoopingVideo(path: UiAssets.loading),
                            ),
                          )
                        else if (controller.errorUpsell != null)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18.0,
                              ),
                              child: ApiErrorWidget(
                                type: controller.errorUpsell!,
                              ),
                            ),
                          )
                        else
                          SliverPadding(
                            padding: const .only(bottom: 10, right: 18, left: 18),
                            sliver: SliverList.separated(
                              itemBuilder: (context, index) {
                                final item = controller.upsellProducts[index];
                                return Column(
                                  crossAxisAlignment: .start,
                                  children: [
                                    Text(
                                      item.introductoryText,
                                      style: Get.textTheme.titleSmall?.copyWith(
                                        fontWeight: .w500,
                                        fontSize: FontSize.s12,
                                      ),
                                    ),
                                    Text(
                                      item.description,
                                      style: Get.textTheme.titleSmall?.copyWith(
                                        fontWeight: .w400,
                                        fontSize: FontSize.s12,
                                      ),
                                    ),
                                    4.verticalSpace,
                                    CartProductItem(
                                      // item: CartProductModel(
                                      //   product: item.product,
                                      //   selectedOption: [],
                                      //   qty: item.virtualQuantity,
                                      // ),
                                      item: CartItemEntity(
                                        id: item.id,
                                        productId: item.productId,
                                        productName: item.product.name,
                                        productImage: item.product.imageUrl,
                                        quantity: item.virtualQuantity,
                                        originalUnitPrice: item.product.oldPrice
                                            .toString(),
                                        finalUnitPrice: item.product.price
                                            .toString(),
                                        offerId: 0,
                                        meta: CartItemMetaModel().toDomain(),
                                        lineTotal: item.product.price.toString(),
                                        lineDiscount: '',
                                      ),
                                      onTapIncrease: () =>
                                          controller.onTapIncrease(index),
                                      onTapDecrease: () =>
                                          controller.onTapDecrease(index),
                                    ),
                                  ],
                                );
                              },
                              separatorBuilder: (context, index) =>
                                  15.verticalSpace,
                              itemCount: controller.upsellProducts.length,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

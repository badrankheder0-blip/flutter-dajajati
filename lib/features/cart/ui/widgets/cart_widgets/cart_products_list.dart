import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/cart/controllers/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'cart_product_item.dart';

class CartProductsList extends GetView<CartController> {
  const CartProductsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const .symmetric(vertical: 20, horizontal: 8),
      sliver: Obx(
        () => SliverList.separated(
          itemBuilder: (context, index) => CartProductItem(
            item: controller.products[index],
            onTapIncrease: () => controller.onTapIncrease(index),
            onTapDecrease: () => controller.onTapDecrease(index),
          ),
          separatorBuilder: (context, index) => 12.verticalSpace,
          itemCount: controller.products.length,
        ),
      ),
    );
  }
}

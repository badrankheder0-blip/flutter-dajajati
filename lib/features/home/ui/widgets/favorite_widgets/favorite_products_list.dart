import 'package:dajajati/features/home/controllers/favorite_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/product/product_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoriteProductsList extends GetView<FavoriteController> {
  const FavoriteProductsList({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.getFavoriteProducts,
      child: GridView.builder(
        padding: const .symmetric(horizontal: 24, vertical: 43),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 160.5,
          mainAxisExtent: 207 + 12,
          crossAxisSpacing: 24,
          mainAxisSpacing: 24,
          childAspectRatio: 160.5 / (207 + 12),
        ),
        itemBuilder: (context, index) =>
            ProductItem(item: controller.products[index]),
        itemCount: controller.products.length,
      ),
    );
  }
}

import 'package:dajajati/features/search/controllers/search_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/product/product_item.dart';
import 'package:dajajati/features/shared/ui/widgets/product/product_loading.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SearchProductsList extends GetView<ProductSearchController> {
  const SearchProductsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.loadingSearch
          ? SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 160.5,
                  mainAxisExtent: 207 + 12,
                  crossAxisSpacing: 24,
                  mainAxisSpacing: 24,
                  childAspectRatio: 160.5 / (207 + 12),
                ),
                itemBuilder: (context, index) => const ProductLoading(),
                itemCount: 4,
              ),
            )
          : SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 160.5,
                  mainAxisExtent: 207 + 12,
                  crossAxisSpacing: 24,
                  mainAxisSpacing: 24,
                  childAspectRatio: 160.5 / (207 + 12),
                ),
                itemBuilder: (context, index) {
                  if (index == controller.products.length) {
                    return const Center(child: CupertinoActivityIndicator());
                  }
                  return ProductItem(item: controller.products[index]);
                },
                itemCount: controller.loadingSearchPagination
                    ? controller.products.length + 1
                    : controller.products.length,
              ),
            ),
    );
  }
}

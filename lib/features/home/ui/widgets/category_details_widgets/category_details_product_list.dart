import 'package:dajajati/features/home/controllers/category_details_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/product/product_item.dart';
import 'package:dajajati/features/shared/ui/widgets/product/product_loading.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CategoryDetailsProductList extends GetView<CategoryDetailsController> {
  const CategoryDetailsProductList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.loadingProducts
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
          : controller.errorProduct != null
          ? SliverFillRemaining(
              hasScrollBody: false,
              child: ApiErrorWidget(type: controller.errorProduct!),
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
                  if (controller.loadingProductsPagination &&
                      index == controller.products.length) {
                    return const Center(child: CupertinoActivityIndicator());
                  }
                  return ProductItem(item: controller.products[index]);
                },
                itemCount: controller.loadingProductsPagination
                    ? controller.products.length + 1
                    : controller.products.length,
              ),
            ),
    );
  }
}

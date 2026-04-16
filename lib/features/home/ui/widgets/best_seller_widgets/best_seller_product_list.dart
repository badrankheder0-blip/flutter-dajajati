import 'package:dajajati/features/home/controllers/best_seller_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/product/product_item.dart';
import 'package:dajajati/features/shared/ui/widgets/product/product_loading.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BestSellerProductList extends GetView<BestSellerController> {
  const BestSellerProductList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => RefreshIndicator(
        onRefresh: controller.getMostSellesProduct,
        child: CustomScrollView(
          controller: controller.scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            controller.loadingMostSelles
                ? SliverPadding(
                    padding: const .symmetric(horizontal: 24, vertical: 43),
                    sliver: SliverGrid.builder(
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 160.5,
                            mainAxisExtent: 207 + 12,
                            crossAxisSpacing: 24,
                            mainAxisSpacing: 24,
                            childAspectRatio: 160.5 / (207 + 12),
                          ),
                      itemBuilder: (context, index) => const ProductLoading(),
                      itemCount: 6,
                    ),
                  )
                : controller.errorMostSelles != null
                ? SliverFillRemaining(
                    hasScrollBody: false,
                    child: ApiErrorWidget(type: controller.errorMostSelles!),
                  )
                : SliverPadding(
                    padding: const .symmetric(horizontal: 24, vertical: 43),
                    sliver: SliverGrid.builder(
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 160.5,
                            mainAxisExtent: 207 + 12,
                            crossAxisSpacing: 24,
                            mainAxisSpacing: 24,
                            childAspectRatio: 160.5 / (207 + 12),
                          ),
                      itemBuilder: (context, index) {
                        if (index == controller.mostSelles.length) {
                          return const Center(
                            child: CupertinoActivityIndicator(),
                          );
                        }
                        return ProductItem(item: controller.mostSelles[index]);
                      },
                      itemCount: controller.loadingMostSellesPaginate
                          ? controller.mostSelles.length + 1
                          : controller.mostSelles.length,
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

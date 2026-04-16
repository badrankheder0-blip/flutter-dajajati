import 'package:anchor_scroll_controller/anchor_scroll_controller.dart';
import 'package:dajajati/features/home/controllers/branch_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'branch_category_products_widget.dart';

class BranchCategoryProductsList extends GetView<BranchController> {
  const BranchCategoryProductsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      ()=> SliverPadding(
        padding: .only(
          left: 8,
          right: 8,
          bottom: controller.cartController.products.isNotEmpty ? 30 : 45,
        ),
        sliver: SliverList.builder(
          itemBuilder: (context, index) {
            return AnchorItemWrapper(
              index: index,
              controller: controller.scrollController,
              child: BranchCategoryProductsWidget(
                title: controller.categories[index].name,
                values: controller.categories[index].products,
              ),
            );
          },
          itemCount: controller.categories.length,
        ),
      ),
    );
  }
}

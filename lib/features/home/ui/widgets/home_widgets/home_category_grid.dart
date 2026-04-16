import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/category/category_item.dart';
import 'package:dajajati/features/shared/ui/widgets/loading/custom_shimmer.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeCategoryGrid extends GetView<HomeController> {
  const HomeCategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 22),
      sliver: Obx(
        () => controller.loadingCategories
            ? SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 80,
                  childAspectRatio: 80 / 66,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 26,
                  mainAxisExtent: 66,
                ),
                itemBuilder: (context, index) {
                  return CustomShimmer.rectangle(radius: 8);
                },
                itemCount: 8,
              )
            : controller.errorCategories.isNotEmpty
            ? SizedBox(
                height: 200,
                child: Center(
                  child: Column(
                    spacing: 20,
                    mainAxisAlignment: .center,
                    children: [
                      Text(
                        controller.errorCategories,
                        style: Get.textTheme.titleSmall?.copyWith(
                          fontSize: FontSize.s14,
                          fontWeight: .w500,
                        ),
                      ),
                      IconButton(
                        onPressed: controller.getCategories,
                        icon: Icon(
                          Icons.refresh,
                          color: Get.theme.colorScheme.onSurface,
                          size: 35,
                        ),
                      ),
                    ],
                  ),
                ),
              ).toSliver
            : SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 80,
                  childAspectRatio: 80 / 66,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 26,
                  mainAxisExtent: 66,
                ),
                itemBuilder: (context, index) {
                  return CategoryItem(
                    onTap: () => Get.toNamed(
                      AppRoutes.categoryDetailsRoute,
                      arguments: {
                        'categories': controller.categories,
                        'selectedCategory': controller.categories[index],
                      },
                    ),
                    item: controller.categories[index],
                  );
                },
                itemCount: controller.categories.length,
              ),
      ),
    );
  }
}

import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/search/controllers/search_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/category/category_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchCategoryList extends GetView<ProductSearchController> {
  const SearchCategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 66,
      child: ListView.separated(
        padding: const .symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => Obx(() {
          final item = controller.categories[index];
          return CategoryItem(
            onTap: () => controller.onCategorySelected(item),
            isSelected: controller.selectedCategory?.id == item.id,
            item: item,
          );
        }),
        separatorBuilder: (context, index) => 8.horizontalSpace,
        itemCount: controller.categories.length,
      ),
    );
  }
}

import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/category_details_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/category/category_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryDetailsCategoryList extends GetView<CategoryDetailsController> {
  const CategoryDetailsCategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 66,
      child: ListView.separated(
        padding: const .symmetric(horizontal: 10),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => Obx(
          () => CategoryItem(
            isSelected:
                controller.categories[index].id ==
                controller.selectedCategory.id,
            item: controller.categories[index],
            onTap: () => controller.onChangeSelectedCategory(
              controller.categories[index],
            ),
          ),
        ),
        separatorBuilder: (context, index) => 8.horizontalSpace,
        itemCount: controller.categories.length,
      ),
    );
  }
}

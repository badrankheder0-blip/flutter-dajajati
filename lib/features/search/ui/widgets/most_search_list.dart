import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/search/controllers/search_controller.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'search_recent_or_most_item.dart';

class MostSearchList extends GetView<ProductSearchController> {
  const MostSearchList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.loadingMostSearch) {
        return const Center(child: CupertinoActivityIndicator()).toSliver;
      }
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: Wrap(
          spacing: 7,
          runSpacing: 18,
          children: List.generate(controller.mostSearchProducts.length, (
            index,
          ) {
            return SearchRecentOrMostItem(
              icon: UiAssets.mostSearch,
              item: controller.mostSearchProducts[index],
              onTap: controller.onTapMostSearch,
            );
          }),
        ).toSliver,
      );
    });
  }
}

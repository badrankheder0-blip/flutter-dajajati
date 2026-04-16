import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/branch_controller.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'branch_tab_item.dart';

class BranchTabsBar extends GetView<BranchController> {
  const BranchTabsBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      automaticallyImplyLeading: false,
      primary: true,
      titleSpacing: 0,
      pinned: true,
      backgroundColor: Get.theme.scaffoldBackgroundColor,
      surfaceTintColor: Get.theme.scaffoldBackgroundColor,
      foregroundColor: Get.theme.scaffoldBackgroundColor,
      title: Container(
        width: 1.w(context),
        color: Theme.of(context).scaffoldBackgroundColor,
        child: DefaultTabController(
          length: controller.categories.length,
          child: TabBar(
            controller: controller.tabController,
            overlayColor: const WidgetStatePropertyAll(Colors.transparent),
            dividerColor: Colors.transparent,
            labelColor: Colors.transparent,
            unselectedLabelColor: Colors.transparent,
            tabs: .generate(controller.categories.length, (index) {
              return Obx(() {
                bool active = controller.currentIndex == index;
                return BranchTabItem(
                  active: active,
                  isLast: index == controller.categories.length - 1,
                  title: controller.categories[index].name,
                  icon: UiAssets.cat(controller.categories[index].id),
                );
              });
            }),
            labelPadding: .zero,
            padding: const .symmetric(horizontal: 14),
            onTap: controller.onChangedIndex,
            isScrollable: true,
            tabAlignment: .start,
            indicatorColor: Colors.transparent,
          ),
        ),
      ),
      shadowColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
    );
  }
}

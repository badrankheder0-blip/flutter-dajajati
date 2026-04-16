import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/home/data/enum/ordering_process.dart';
import 'package:dajajati/features/home/ui/widgets/home_widgets/home_app_bar.dart';
import 'package:dajajati/features/home/ui/widgets/home_widgets/home_best_seller.dart';
import 'package:dajajati/features/home/ui/widgets/home_widgets/home_branch_list.dart';
import 'package:dajajati/features/home/ui/widgets/home_widgets/home_categories_widget.dart';
import 'package:dajajati/features/home/ui/widgets/home_widgets/home_category_grid.dart';
import 'package:dajajati/features/home/ui/widgets/home_widgets/home_dajajatech_widget.dart';
import 'package:dajajati/features/home/ui/widgets/home_widgets/home_iso_widget.dart';
import 'package:dajajati/features/home/ui/widgets/home_widgets/home_slider_widget.dart';
import 'package:dajajati/features/home/ui/widgets/home_widgets/home_track_order_widget.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const HomeAppBar(),
      body: Obx(
        () => RefreshIndicator(
          onRefresh: controller.refreshHome,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              if (controller.progress.nextReward.id != 0 ||
                  controller.loadingProgressPoint)
                45.verticalSpace.toSliver
              else
                20.verticalSpace.sliverBox,
              const HomeSliderWidget().toSliver,
              16.verticalSpace.toSliver,
              if (controller.mainController.currentOrder != null)
                const HomeTrackOrderWidget().toSliver,
              const HomeDajajatechWidget().toSliver,
              if (controller.orderProcessValue == OrderingProcess.delivery) ...[
                20.verticalSpace.toSliver,
                const HomeCategoriesWidget().toSliver,
                const HomeCategoryGrid(),
                14.verticalSpace.toSliver,
                const HomeBestSeller().toSliver,
                if (controller.mostSelles.isNotEmpty ||
                    controller.loadingMostSelles)
                  46.verticalSpace.toSliver
                else
                  20.verticalSpace.toSliver,
              ] else ...[
                25.verticalSpace.toSliver,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    AppStrings.dajajatiChainBranches.tr,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s16,
                      fontWeight: .w700,
                    ),
                  ),
                ).toSliver,
                const HomeBranchList(),
              ],
              const HomeIsoWidget().toSliver,
              20.verticalSpace.toSliver,
            ],
          ),
        ),
      ),
    );
  }
}

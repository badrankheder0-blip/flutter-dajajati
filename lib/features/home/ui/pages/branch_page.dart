import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/cart/ui/widgets/cart_bottom_sheet_widget.dart';
import 'package:dajajati/features/home/controllers/branch_controller.dart';
import 'package:dajajati/features/home/ui/widgets/branch_widgets/branch_category_products_list.dart';
import 'package:dajajati/features/home/ui/widgets/branch_widgets/branch_image.dart';
import 'package:dajajati/features/home/ui/widgets/branch_widgets/branch_tabs_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BranchPage extends GetView<BranchController> {
  const BranchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: GeneralAppBar(title: controller.branch.name),
        body: RefreshIndicator(
          onRefresh: controller.getBranchDetails,
          child: CustomScrollView(
            controller: controller.scrollController,
            slivers: [
              if (controller.loadingBranch)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: LoopingVideo(path: UiAssets.loading)),
                )
              else if (controller.branchError != null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: ApiErrorWidget(type: controller.branchError!),
                )
              else ...[
                const BranchImage().toSliver,
                52.verticalSpace.toSliver,
                const BranchTabsBar(),
                const BranchCategoryProductsList(),
              ],
            ],
          ),
        ),
        bottomNavigationBar: controller.cartController.products.isEmpty
            ? const SizedBox.shrink()
            : const CartBottomSheetWidget(),
      ),
    );
  }
}

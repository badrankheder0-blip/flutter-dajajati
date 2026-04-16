import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/home_controller.dart';
import 'package:dajajati/features/home/ui/widgets/home_widgets/home_branch_item_loading.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'home_branch_item.dart';

class HomeBranchList extends GetView<HomeController> {
  const HomeBranchList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.loadingBranches
          ? SliverPadding(
              padding: const .all(25),
              sliver: SliverList.separated(
                itemBuilder: (context, index) => const HomeBranchItemLoading(),
                separatorBuilder: (context, index) => 17.verticalSpace,
                itemCount: 4,
              ),
            )
          : controller.errorBranches != null
          ? SliverFillRemaining(
              hasScrollBody: false,
              child: ApiErrorWidget(type: controller.errorBranches!),
            )
          : SliverPadding(
              padding: const .all(25),
              sliver: SliverList.separated(
                itemBuilder: (context, index) {
                  if (index == controller.branches.length) {
                    return const Center(child: CupertinoActivityIndicator());
                  }
                  return HomeBranchItem(item: controller.branches[index]);
                },
                separatorBuilder: (context, index) => 17.verticalSpace,
                itemCount: controller.loadingBranchesPagination
                    ? controller.branches.length + 1
                    : controller.branches.length,
              ),
            ),
    );
  }
}

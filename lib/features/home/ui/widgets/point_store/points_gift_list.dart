import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/point_store_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'points_gift_item.dart';

class PointsGiftList extends GetView<PointStoreController> {
  const PointsGiftList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.loadingStore
          ? const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: LoopingVideo(path: UiAssets.loading)),
            )
          : controller.errorStore != null
          ? SliverFillRemaining(
              hasScrollBody: false,
              child: ApiErrorWidget(type: controller.errorStore!),
            )
          : controller.pointStore.isEmpty
          ? SliverFillRemaining(
              child: Center(
                child: Text(
                  AppStrings.thereAreNoRewardsCurrentlyAvailable.tr,
                  style: Get.textTheme.titleSmall?.copyWith(
                    fontWeight: .w500,
                    fontSize: FontSize.s14,
                  ),
                ),
              ),
            )
          : SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: 27,
                vertical: 21,
              ).add(const .only(bottom: 20)),
              sliver: SliverList.separated(
                itemBuilder: (context, index) => PointsGiftItem(
                  item: controller.pointStore[index],
                  onTapRedeem: controller.redeemCode,
                ),
                separatorBuilder: (context, index) => 16.verticalSpace,
                itemCount: controller.pointStore.length,
              ),
            ),
    );
  }
}

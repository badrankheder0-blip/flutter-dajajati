import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/home/controllers/point_store_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyPointsWidget extends GetView<PointStoreController> {
  const MyPointsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child: Row(
        spacing: 16,
        children: [
          Container(
            width: 85,
            height: 85,
            padding: const .all(16),
            decoration: BoxDecoration(
              color: Get.theme.cardColor,
              shape: .circle,
              border: .all(
                color: Get.theme.colorScheme.primary.withAlpha(125),
                strokeAlign: BorderSide.strokeAlignInside,
              ),
            ),
            child: const AppIcon(icon: UiAssets.chickenLogo),
          ),
          Obx(
            () => Expanded(
              child: Column(
                spacing: 8,
                crossAxisAlignment: .start,
                children: [
                  Text(
                    '${controller.progress.userPoints} ${AppStrings.point.tr}',
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontWeight: .w500,
                      fontSize: FontSize.s12,
                      color: Get.theme.colorScheme.primaryContainer,
                    ),
                  ),
                  LinearProgressIndicator(
                    backgroundColor: Get.theme.colorScheme.outline,
                    value: controller.progress.progressPercent / 100,
                    borderRadius: .circular(10),
                  ),
                  Text(
                    controller.progress.nextReward.rewardName,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s12,
                      fontWeight: .w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).toSliver;
  }
}

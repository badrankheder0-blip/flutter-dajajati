import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThanksForRateDialog extends StatelessWidget {
  const ThanksForRateDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 24),
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .center,
              children: [
                8.verticalSpace,
                Text(
                  AppStrings.thankYouForYourReviewOfYourOrder.tr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w700,
                    fontSize: FontSize.s20,
                  ),
                ),
                24.verticalSpace,
                const LoopingVideo(path: UiAssets.ratingAnimation),
                // const AppIcon(icon: UiAssets.dajajatiRate),
                24.verticalSpace,
                Text(
                  AppStrings.weAppreciateYourTimeAndHopeToServeYouAgainSoon.tr,
                  textAlign: .center,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s16,
                    fontWeight: .w400,
                    color: Get.theme.colorScheme.scrim,
                  ),
                ),
                24.verticalSpace,
                ElevatedButton(
                  onPressed: Get.back,
                  child: Text(AppStrings.ok.tr),
                ),
              ],
            ),
          ),
          PositionedDirectional(
            top: 0,
            start: -5,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Get.back(result: false),
            ),
          ),
        ],
      ),
    );
  }
}

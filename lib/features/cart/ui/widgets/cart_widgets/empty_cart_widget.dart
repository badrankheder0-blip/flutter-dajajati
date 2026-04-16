import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmptyCartWidget extends StatelessWidget {
  const EmptyCartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          const LoopingVideo(path: UiAssets.cartEmpty),
          Text(
            AppStrings.cartIsEmpty.tr,
            style: Get.textTheme.labelSmall?.copyWith(
              fontWeight: .w700,
              fontSize: FontSize.s22,
              color: Get.theme.colorScheme.tertiaryFixedDim,
            ),
          ),
        ],
      ),
    );
  }
}

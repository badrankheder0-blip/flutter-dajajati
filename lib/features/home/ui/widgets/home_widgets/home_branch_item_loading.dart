import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/features/shared/ui/widgets/loading/custom_shimmer.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeBranchItemLoading extends StatelessWidget {
  const HomeBranchItemLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: .circular(8),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const .only(
              topLeft: .circular(8),
              topRight: .circular(8),
            ),
            child: AspectRatio(
              aspectRatio: 342 / 180,
              child: CustomShimmer.rectangle(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(9),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      CustomShimmer.rectangle(
                        width: .4.w(context),
                        height: 8,
                        radius: 8,
                      ),
                      4.verticalSpace,
                      Row(
                        spacing: 4,
                        children: [
                          AppIcon(
                            icon: UiAssets.mapPoint,
                            color: Get.theme.colorScheme.primaryContainer,
                          ),
                          CustomShimmer.rectangle(
                            width: .5.w(context),
                            height: 8,
                            radius: 8,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Stack(
                  alignment: AlignmentDirectional.bottomEnd,
                  children: [
                    const AppIcon(icon: UiAssets.chickenLogo),
                    Container(
                      width: 11,
                      height: 11,
                      decoration: BoxDecoration(
                        color: Get.theme.colorScheme.inverseSurface,
                        shape: .circle,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

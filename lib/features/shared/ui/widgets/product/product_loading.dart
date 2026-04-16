import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/features/shared/ui/widgets/loading/custom_shimmer.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductLoading extends StatelessWidget {
  const ProductLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160.5,
      padding: const .all(8),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: .circular(12),
        boxShadow: [
          BoxShadow(
            color: Get.theme.shadowColor.withAlpha(15),
            offset: const Offset(0, 4),
            blurRadius: 6,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: .circular(10),
                child: CustomShimmer.rectangle(
                  height: 100,
                  width: 1.w(context),
                ),
              ),
              PositionedDirectional(
                top: 6,
                start: 5,
                child: Container(
                  width: 26,
                  height: 26,
                  padding: const .all(4),
                  decoration: BoxDecoration(
                    shape: .circle,
                    color: Get.theme.cardColor,
                  ),
                  child: AppIcon(
                    icon: UiAssets.favorite,
                    color: Get.theme.colorScheme.primaryContainer,
                  ),
                ),
              ),
            ],
          ),
          5.verticalSpace,
          CustomShimmer.rectangle(width: .2.w(context), height: 8, radius: 8),
          8.verticalSpace,
          CustomShimmer.rectangle(width: .4.w(context), height: 8, radius: 8),
          8.verticalSpace,
          CustomShimmer.rectangle(width: .4.w(context), height: 8, radius: 8),
        ],
      ),
    );
  }
}

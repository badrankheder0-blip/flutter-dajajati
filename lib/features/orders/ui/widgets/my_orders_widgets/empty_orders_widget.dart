import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmptyOrdersWidget extends StatelessWidget {
  const EmptyOrdersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 28,
        children: [
          const Spacer(),
          const AppIcon(icon: UiAssets.emptyOrders),
          Text(
            AppStrings.noOrders.tr,
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: FontSize.s22,
              fontWeight: .w700,
              color: Get.theme.colorScheme.tertiaryFixedDim,
            ),
          ),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}

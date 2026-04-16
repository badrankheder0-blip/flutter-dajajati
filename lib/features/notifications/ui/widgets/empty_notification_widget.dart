import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmptyNotificationWidget extends StatelessWidget {
  const EmptyNotificationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: .center,
        spacing: 28,
        children: [
          const AppIcon(icon: UiAssets.emptyNotification),
          Text(
            AppStrings.noNotifications.tr,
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

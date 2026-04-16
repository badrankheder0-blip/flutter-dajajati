import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FoodSafetyPage extends StatelessWidget {
  const FoodSafetyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.foodSafety.tr),
      body: SingleChildScrollView(
        padding: const .symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            Image.asset(UiAssets.isoImage, width: 139, height: 129),
            27.verticalSpace,
            Text(
              AppStrings.foodSafetyDescription.tr,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w500,
                fontSize: FontSize.s16,
                color: Get.theme.colorScheme.secondaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

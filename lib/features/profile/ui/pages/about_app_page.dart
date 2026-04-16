import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.aboutTheApp.tr),
      body: SingleChildScrollView(
        padding: const .symmetric(horizontal: 20, vertical: 36),
        child: Column(
          spacing: 30,
          children: [
            SizedBox(width: 224, child: Image.asset(UiAssets.onBoarding(3))),
            Text(
              AppStrings.aboutAppDescription.tr,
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

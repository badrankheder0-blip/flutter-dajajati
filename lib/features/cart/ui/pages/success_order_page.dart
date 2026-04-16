import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/shared/ui/widgets/video/looping_video.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccessOrderPage extends StatefulWidget {
  const SuccessOrderPage({super.key});

  @override
  State<SuccessOrderPage> createState() => _SuccessOrderPageState();
}

class _SuccessOrderPageState extends State<SuccessOrderPage> {
  @override
  void initState() {
    returnToHome();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48.0),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              const LoopingVideo(path: UiAssets.sentOrder),
              // Image.asset(UiAssets.success, width: 150, height: 150),
              42.verticalSpace,
              Text(
                AppStrings.thankYouForYourOrderFromDajajati.tr,
                textAlign: .center,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: FontSize.s16,
                  fontWeight: .w700,
                ),
              ),
              8.verticalSpace,
              Text(
                AppStrings
                    .yourOrderIsBeingProcessedAndWillReachYouAsSoonAsPossible
                    .tr,
                textAlign: .center,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: FontSize.s16,
                  fontWeight: .w400,
                  color: Get.theme.colorScheme.scrim,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> returnToHome() async {
    await Future.delayed(const Duration(seconds: 4));
    Get.until((route) => Get.currentRoute == AppRoutes.mainRoute);
  }
}

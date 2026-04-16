import 'package:dajajati/app/core/services/shared_prefs_service.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final _sharedPref = Get.find<SharedPrefsService>();

  Future<void> goToNextRoute() async {
    await Future.delayed(const Duration(seconds: 3));
    await _sharedPref.setCurrentSkipValue(true);
    Get.offAllNamed(AppRoutes.onBoardingRoute);
  }

  @override
  void initState() {
    goToNextRoute();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.w(context),
      height: 1.h(context),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(UiAssets.welcome),
          fit: .cover,
        ),
      ),
      padding: const EdgeInsets.only(bottom: 50),
      alignment: .bottomCenter,
      child: RichText(
        textAlign: .center,
        text: TextSpan(
          children: [
            TextSpan(
              text: '${AppStrings.welcome.tr}\n',
              style: Get.textTheme.titleMedium?.copyWith(
                fontSize: FontSize.s22,
                fontWeight: FontWeight.w700,
                color: Get.theme.colorScheme.onPrimary,
              ),
            ),
            TextSpan(
              text: AppStrings.appName.tr,
              style: Get.textTheme.titleMedium?.copyWith(
                fontSize: FontSize.s40,
                fontWeight: FontWeight.w900,
                color: Get.theme.colorScheme.onPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

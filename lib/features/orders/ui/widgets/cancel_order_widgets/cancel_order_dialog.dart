import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CancelOrderDialog extends StatelessWidget {
  const CancelOrderDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Dialog(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: .min,
                spacing: 24,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      AppStrings.yourOrderHasBeenCancelled.tr,
                      textAlign: .center,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s20,
                        fontWeight: .w700,
                      ),
                    ),
                  ),
                  const AppIcon(icon: UiAssets.dajajatiCancelOrder),
                  Column(
                    spacing: 8,
                    children: [
                      Text(
                        AppStrings.weAreSorryToSeeYourOrderCancelled.tr,
                        textAlign: .center,
                        style: Get.textTheme.labelSmall?.copyWith(
                          fontSize: FontSize.s16,
                          fontWeight: .w700,
                        ),
                      ),
                      Text(
                        AppStrings.cancelOrderDescription.tr,
                        textAlign: .center,
                        style: Get.textTheme.labelSmall?.copyWith(
                          fontSize: FontSize.s16,
                          fontWeight: .w400,
                          color: Get.theme.colorScheme.scrim,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: returnToHome,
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
                onPressed: returnToHome,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void returnToHome() {
    Get.until((route) => Get.currentRoute == AppRoutes.mainRoute);
  }
}

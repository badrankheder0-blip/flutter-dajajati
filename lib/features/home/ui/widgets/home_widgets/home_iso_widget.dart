import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeIsoWidget extends StatelessWidget {
  const HomeIsoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.w(context),
      margin: const .symmetric(horizontal: 25),
      padding: const .all(16),
      decoration: BoxDecoration(
        borderRadius: .circular(12),
        gradient: LinearGradient(
          colors: [Get.theme.colorScheme.primary, Get.theme.cardColor],
          begin: AlignmentDirectional.bottomStart,
          end: AlignmentDirectional.topEnd,
          stops: const [0.0, 1.0],
        ),
      ),
      child: Column(
        spacing: 16,
        children: [
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      AppStrings.isoTitle.tr,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontWeight: .w700,
                        fontSize: FontSize.s14,
                      ),
                    ),
                    Text(
                      AppStrings.isoDescription.tr,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontWeight: .w400,
                        fontSize: FontSize.s12,
                      ),
                    ),
                  ],
                ),
              ),
              Image.asset(UiAssets.isoImage, width: 71, height: 66),
            ],
          ),
          ElevatedButton(
            onPressed: () => Get.toNamed(AppRoutes.foodSafetyRoute),
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(
                Get.theme.colorScheme.onPrimary,
              ),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(borderRadius: .circular(8)),
              ),
            ),
            child: Text(AppStrings.showDetails.tr),
          ),
        ],
      ),
    );
  }
}

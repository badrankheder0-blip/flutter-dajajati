import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeDajajatechWidget extends StatelessWidget {
  const HomeDajajatechWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.w(context),
      margin: const .symmetric(horizontal: 25),
      padding: const .symmetric(vertical: 20, horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: .circular(12),
        gradient: LinearGradient(
          colors: [Get.theme.colorScheme.primary, Get.theme.cardColor],
          begin: AlignmentDirectional.bottomStart,
          end: AlignmentDirectional.topEnd,
          stops: const [0.0, 1.0],
        ),
      ),
      child: Row(
        spacing: 14,
        children: [
          Image.asset(UiAssets.dajajatech, width: 50, height: 64),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  AppStrings.dajajatech.tr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w700,
                    fontSize: FontSize.s14,
                  ),
                ),
                Text(
                  AppStrings.dajajatechDescription.tr,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s12,
                    fontWeight: .w400,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () => Get.toNamed(AppRoutes.dajajatechRoute),
            child: Text(
              AppStrings.startTheConversation.tr,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w500,
                fontSize: FontSize.s12,
                decoration: .underline,
                decorationColor: Get.theme.colorScheme.onSurface,
                decorationThickness: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'suggestion_item.dart';

class AiInitialPage extends StatelessWidget {
  const AiInitialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const .symmetric(horizontal: 40),
      child: Column(
        children: [
          const AppIcon(icon: UiAssets.dajajatiArabic),
          12.verticalSpace,
          Text(
            AppStrings.dajajatiSmartChat.tr,
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: FontSize.s16,
              fontWeight: .w700,
              color: Get.theme.colorScheme.primaryFixed,
            ),
          ),
          20.verticalSpace,
          ...List.generate(5, (index) {
            return Column(
              children: [
                SuggestionItem(title: AppStrings.suggestion(index).tr),
                11.verticalSpace,
              ],
            );
          }),
          11.verticalSpace,
          Text(
            AppStrings.suggestionDescription.tr,
            textAlign: .center,
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: FontSize.s12,
              fontWeight: .w500,
              color: Get.theme.colorScheme.primaryFixed,
            ),
          ),
          110.verticalSpace,
        ],
      ),
    );
  }
}

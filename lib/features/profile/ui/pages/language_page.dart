import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/profile/controllers/profile_language_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguagePage extends GetView<ProfileLanguageController> {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.changeLanguage.tr),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Obx(
          () => RadioGroup(
            groupValue: controller.langValue,
            onChanged: controller.onChangeLang,
            child: Column(
              children: [
                InkWell(
                  onTap: () => controller.onChangeLang('en'),
                  child: Row(
                    spacing: 16,
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: Radio(
                          value: 'en',
                          fillColor: .resolveWith((states) {
                            if (states.contains(WidgetState.selected)) {
                              return Get.theme.colorScheme.primaryContainer;
                            }
                            return Get.theme.colorScheme.tertiaryFixed;
                          }),
                        ),
                      ),
                      Text(
                        AppStrings.english.tr,
                        style: Get.textTheme.labelSmall?.copyWith(
                          fontWeight: .w700,
                          fontSize: FontSize.s20,
                        ),
                      ),
                    ],
                  ),
                ),
                18.verticalSpace,
                InkWell(
                  onTap: () => controller.onChangeLang('ar'),
                  child: Row(
                    spacing: 16,
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: Radio(
                          value: 'ar',
                          fillColor: .resolveWith((states) {
                            if (states.contains(WidgetState.selected)) {
                              return Get.theme.colorScheme.primaryContainer;
                            }
                            return Get.theme.colorScheme.tertiaryFixed;
                          }),
                        ),
                      ),
                      Text(
                        AppStrings.arabic.tr,
                        style: Get.textTheme.labelSmall?.copyWith(
                          fontWeight: .w700,
                          fontSize: FontSize.s20,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
          ).add(const .only(bottom: 24)),
          child: ElevatedButton(
            onPressed: controller.onTapConfirm,
            child: Text(AppStrings.confirm.tr),
          ),
        ),
      ),
    );
  }
}

import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/profile/controllers/profile_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/features/shared/ui/widgets/images/user_image.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'edit_user_bottom_sheet.dart';

class UserCardWidget extends GetView<ProfileController> {
  const UserCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        spacing: 16,
        children: [
          UserImage(
            width: 65,
            height: 65,
            padding: 5,
            genderType: controller.profile.gender,
            userType: controller.profile.type,
          ),
          Expanded(
            child: Column(
              spacing: 5,
              crossAxisAlignment: .start,
              children: [
                Text(
                  controller.profile.name,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w700,
                    fontSize: FontSize.s18,
                  ),
                ),
                Row(
                  spacing: 6,
                  children: [
                    const AppIcon(icon: UiAssets.phone),
                    Flexible(
                      child: Text(
                        controller.profile.countryCode +
                            controller.profile.phoneNumber,
                        textDirection: .ltr,
                        style: Get.textTheme.labelSmall?.copyWith(
                          fontWeight: .w500,
                          fontSize: FontSize.s12,
                          color: Get.theme.disabledColor,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  spacing: 6,
                  children: [
                    const AppIcon(icon: UiAssets.user),
                    Flexible(
                      child: Text(
                        '${AppStrings.identificationNumber.tr}: ${controller.profile.referralCode}',
                        style: Get.textTheme.labelSmall?.copyWith(
                          fontWeight: .w400,
                          fontSize: FontSize.s12,
                          color: Get.theme.disabledColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () => Get.bottomSheet(
              const EditUserBottomSheet(),
              isScrollControlled: true,
            ),
            child: Container(
              width: 42,
              height: 42,
              padding: const .all(8),
              decoration: BoxDecoration(
                shape: .circle,
                color: Get.theme.colorScheme.primary,
              ),
              child: const AppIcon(icon: UiAssets.pen),
            ),
          ),
        ],
      ),
    );
  }
}

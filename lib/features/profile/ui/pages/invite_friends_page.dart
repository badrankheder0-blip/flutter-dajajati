import 'package:dajajati/app/core/services/copy_service.dart';
import 'package:dajajati/app/core/services/share_plus_service.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/profile/controllers/invite_friends_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InviteFriendsPage extends GetView<InviteFriendsController> {
  const InviteFriendsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.inviteFriends.tr),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            Image.asset(
              UiAssets.inviteFrindsGift,
              repeat: ImageRepeat.repeat,
              height: 350,
            ),
            Text(
              AppStrings.imGivingYouASpecialGiftForAFriend.tr,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w500,
                fontSize: FontSize.s16,
                color: Get.theme.colorScheme.secondaryContainer,
              ),
            ),
            18.verticalSpace,
            Text(
              AppStrings.theValueOfTheGiftIsIncreasing.tr,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w500,
                fontSize: FontSize.s15,
                color: Get.theme.colorScheme.primaryContainer,
              ),
            ),
            18.verticalSpace,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    AppStrings.youGetXPoints.trParams({
                      'value': controller
                          .profileController
                          .referral
                          .pointsPerReferral
                          .toString(),
                    }),
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontWeight: .w500,
                      fontSize: FontSize.s16,
                    ),
                  ),
                  5.verticalSpace,
                  Text(
                    AppStrings.inviteFriendsDescription.tr,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontWeight: .w500,
                      fontSize: FontSize.s11,
                      color: Get.theme.colorScheme.primaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            35.verticalSpace,
            Container(
              padding: const .all(16),
              decoration: BoxDecoration(
                color: Get.theme.inputDecorationTheme.fillColor,
                borderRadius: .circular(8),
                border: .all(color: Get.theme.colorScheme.tertiaryContainer),
              ),
              child: Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: Text(
                      controller.profileController.profile.referralCode,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s16,
                        fontWeight: .w400,
                        color: Get.theme.colorScheme.tertiary.withAlpha(75),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => SharePlusService.shareText(
                      AppStrings.shareCodeDescription.trParams({
                        'value':
                            controller.profileController.profile.referralCode,
                      }),
                    ),
                    child: AppIcon(
                      icon: UiAssets.share,
                      color: Get.theme.colorScheme.onSurface,
                    ),
                  ),
                  InkWell(
                    onTap: () => CopyService.copyToClipboard(
                      text: controller.profileController.referral.referralCode,
                    ),
                    child: const AppIcon(icon: UiAssets.copy),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

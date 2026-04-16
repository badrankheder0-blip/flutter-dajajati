import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/auth/controllers/create_account_controller.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InviteFriendCodePage extends GetView<CreateAccountController> {
  const InviteFriendCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isKeyboardOpen = MediaQuery.viewInsetsOf(context).bottom != 0;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              50.verticalSpace,
              SizedBox(width: 207, child: Image.asset(UiAssets.onBoarding(3))),
              32.verticalSpace,
              Text(
                AppStrings.enterYourFriendsCode.tr,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: FontSize.s24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              37.verticalSpace,
              TextFormField(
                controller: controller.referralCodeController,
                decoration: InputDecoration(
                  hintText: AppStrings.yourFriendsCode.tr,
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Get.back();
                  controller.register();
                },
                child: Text(AppStrings.confirmCode.tr),
              ),
              if (isKeyboardOpen) 10.verticalSpace,
              if (!isKeyboardOpen) ...[
                24.verticalSpace,
                InkWell(
                  onTap: () {
                    Get.back();
                    controller.register();
                  },
                  child: Text(
                    AppStrings.iDontHaveAnInvitationCodeFromAFriend.tr,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontWeight: .w400,
                      fontSize: FontSize.s16,
                      decoration: .underline,
                    ),
                  ),
                ),
                40.verticalSpace,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

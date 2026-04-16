
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/profile/controllers/delete_account_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeleteAccountPage extends GetView<DeleteAccountController> {
  const DeleteAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(title: AppStrings.deleteMyAccount.tr),
      body: SingleChildScrollView(
        padding: const .symmetric(vertical: 16, horizontal: 20),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 16,
          children: [
            deleteAccountSection(
              title: AppStrings.deleteAccountTitle1.tr,
              description: AppStrings.deleteAccountDesc1.tr,
            ),
            deleteAccountSection(
              title: AppStrings.deleteAccountTitle2.tr,
              description: AppStrings.deleteAccountDesc2.tr,
            ),
            deleteAccountSection(
              title: AppStrings.deleteAccountTitle3.tr,
              description: AppStrings.deleteAccountDesc3.tr,
            ),
            deleteAccountSection(
              title: AppStrings.deleteAccountTitle4.tr,
              description: AppStrings.deleteAccountDesc4.tr,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        // bottom: false,
        // minimum: .only(bottom: Platform.isIOS ? 20 : 12),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            spacing: 8,
            children: [
              Expanded(
                child: Obx(
                  () => ElevatedButton(
                    onPressed: controller.deleteAccount,
                    child: controller.loading
                        ? const CupertinoActivityIndicator()
                        : Text(AppStrings.confirm.tr),
                  ),
                ),
              ),
              Expanded(
                child: ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: const WidgetStatePropertyAll(
                      Colors.transparent,
                    ),
                    foregroundColor: WidgetStatePropertyAll(
                      Get.theme.colorScheme.onSurface.withAlpha(100),
                    ),
                  ),
                  onPressed: () => Get.back(),
                  child: Text(AppStrings.generalCancel.tr),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget deleteAccountSection({
    required String title,
    required String description,
  }) {
    return Column(
      crossAxisAlignment: .start,
      spacing: 4,
      children: [
        Text(
          title,
          style: Get.textTheme.titleSmall?.copyWith(
            fontSize: FontSize.s16,
            fontWeight: .w700,
          ),
        ),
        Text(
          description,
          style: Get.textTheme.titleSmall?.copyWith(fontSize: FontSize.s14),
        ),
      ],
    );
  }
}

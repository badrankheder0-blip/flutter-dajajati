import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/dajajatech_controller.dart';
import 'package:dajajati/features/home/ui/widgets/dajajatech_widgets/ai_conversation_bottom_sheet.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/configs.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AiFiledWidget extends GetView<DajajatechController> {
  const AiFiledWidget({super.key});

  @override
  Widget build(BuildContext context) {
    bool isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom != 0;

    return Container(
      padding: .only(
        left: 24,
        right: 24,
        bottom: isKeyboardOpen ? 16 : 24,
        top: 16,
      ),
      color: Get.theme.scaffoldBackgroundColor,
      child: Column(
        mainAxisSize: .min,
        spacing: 13,
        children: [
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller.chatController,
                  onTapOutside: (event) => FocusScope.of(context).unfocus(),
                  decoration: InputDecoration(
                    hintText: AppStrings.aiFiledHint.tr,
                    hintStyle: Get.theme.inputDecorationTheme.hintStyle
                        ?.copyWith(fontSize: FontSize.s12, fontWeight: .w400),
                  ),
                  onFieldSubmitted: (value) => controller.sendMessage(),
                ),
              ),
              Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..scaleByDouble(Configs.isArabic ? 1.0 : -1.0, 1.0, 1.0, 1.0),
                child: InkWell(
                  onTap: controller.sendMessage,
                  child: Obx(
                    () => Container(
                      width: 42,
                      height: 42,
                      padding: const .all(8),
                      decoration: BoxDecoration(
                        color: Get.theme.colorScheme.primary,
                        shape: .circle,
                      ),
                      child: controller.loadingSendMessage
                          ? const CupertinoActivityIndicator()
                          : const AppIcon(icon: UiAssets.sendButton),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (!isKeyboardOpen) ...[
            InkWell(
              onTap: () => Get.bottomSheet(
                const AiConversationBottomSheet(),
                isScrollControlled: true,
              ),
              child: Text(
                AppStrings.previousConversations.tr,
                style: Get.textTheme.titleSmall?.copyWith(
                  fontWeight: .w700,
                  fontSize: FontSize.s12,
                  decoration: .underline,
                  decorationColor: Get.theme.colorScheme.onSurface,
                  decorationThickness: 14,
                ),
              ),
            ),
            10.verticalSpace,
          ],
        ],
      ),
    );
  }
}

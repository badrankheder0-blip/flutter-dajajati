import 'dart:ui';

import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/controllers/dajajatech_controller.dart';
import 'package:dajajati/features/home/ui/widgets/dajajatech_widgets/conversation_item.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/api_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AiConversationBottomSheet extends GetView<DajajatechController> {
  const AiConversationBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 5,
          sigmaY: 5,
          tileMode: TileMode.mirror,
        ),
        enabled: true,
        blendMode: BlendMode.srcIn,
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  const Expanded(child: SizedBox.shrink()),
                  InkWell(
                    onTap: () => Get.back(),
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Get.theme.colorScheme.outline,
                        shape: .circle,
                        boxShadow: [
                          BoxShadow(
                            color: Get.theme.cardColor.withAlpha(64),
                            offset: const Offset(0, 4),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.close, size: 28),
                    ),
                  ),
                  28.verticalSpace,
                ],
              ),
            ),
            Container(
              width: 1.w(context),
              padding: const .all(18),
              decoration: BoxDecoration(
                color: Get.theme.cardColor,
                borderRadius: const .vertical(top: .circular(12)),
              ),
              child: Obx(
                () => Column(
                  mainAxisSize: .min,
                  children: [
                    Text(
                      AppStrings.chatArchive.tr,
                      style: Get.textTheme.titleSmall?.copyWith(
                        fontSize: FontSize.s20,
                        fontWeight: .w700,
                      ),
                    ),
                    20.verticalSpace,
                    InkWell(
                      onTap: controller.startNewConversation,
                      child: Row(
                        spacing: 4,
                        children: [
                          const AppIcon(icon: UiAssets.edit),
                          Text(
                            AppStrings.startANewConversation.tr,
                            style: Get.textTheme.titleSmall?.copyWith(
                              fontWeight: .w400,
                              fontSize: FontSize.s18,
                              decoration: .underline,
                              decorationColor: Get.theme.colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                    28.verticalSpace,
                    if (controller.loadingGetConversation)
                      const Center(child: CupertinoActivityIndicator())
                    else if (controller.conversationError != null)
                      ApiErrorWidget(type: controller.conversationError!)
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final item = controller.conversation[index];
                          return ConversationItem(
                            item: item,
                            onTapConversation: controller.onTapConversaion,
                            onDeleteConversation: controller.deleteConversation,
                          );
                        },
                        separatorBuilder: (context, index) => 15.verticalSpace,
                        itemCount: controller.conversation.length,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

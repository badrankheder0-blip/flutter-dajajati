import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/features/home/controllers/dajajatech_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/errors/general_error_widget.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'ai_message_widget.dart';

class AiChatList extends GetView<DajajatechController> {
  const AiChatList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        16.verticalSpace,
        Expanded(
          child: Container(
            margin: const .symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: Get.theme.inputDecorationTheme.fillColor,
              border: Border.symmetric(
                horizontal: BorderSide(
                  color: Get.theme.colorScheme.tertiaryContainer,
                  width: 1,
                ),
              ),
            ),
            child: Obx(
              () => CustomScrollView(
                slivers: [
                  Container(
                    padding: const .all(24),
                    color: Get.theme.colorScheme.surface,
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          'DAJAJATI AI',
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontWeight: .w600,
                            fontSize: FontSize.s16,
                          ),
                        ),
                        const AppIcon(icon: UiAssets.chickenLogo),
                      ],
                    ),
                  ).toSliver,
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 20,
                    ),
                    sliver: SliverList.separated(
                      itemBuilder: (context, index) {
                        final item = controller.messages[index];
                        return AiMessageWidget(item: item);
                      },
                      separatorBuilder: (context, index) => 20.verticalSpace,
                      itemCount: controller.messages.length,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (controller.sendMessageError != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: GeneralErrorWidget(error: controller.sendMessageError!),
          ),
        110.verticalSpace,
      ],
    );
  }
}

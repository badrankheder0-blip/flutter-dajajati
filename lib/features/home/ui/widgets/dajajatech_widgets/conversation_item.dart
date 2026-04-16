import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/home/domain/entities/ai_conversation_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ConversationItem extends StatelessWidget {
  final AiConversationEntity item;
  final void Function(String id) onTapConversation;
  final void Function(String id) onDeleteConversation;

  const ConversationItem({
    super.key,
    required this.item,
    required this.onTapConversation,
    required this.onDeleteConversation,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTapConversation(item.id),
      child: Row(
        spacing: 8,
        children: [
          const AppIcon(icon: UiAssets.messages),
          Expanded(
            child: Text(
              item.title,
              style: Get.textTheme.titleSmall?.copyWith(
                fontSize: FontSize.s12,
                fontWeight: .w500,
                color: Get.theme.colorScheme.inversePrimary,
              ),
            ),
          ),
          PopupMenuButton<String>(
            itemBuilder: (context) {
              return [
                PopupMenuItem<String>(
                  value: 'data',
                  onTap: () => onDeleteConversation(item.id),
                  child: Row(
                    spacing: 8,
                    children: [
                      AppIcon(
                        icon: UiAssets.trash,
                        color: Get.theme.colorScheme.onSurface,
                      ),
                      Text(
                        AppStrings.deleteConversation.tr,
                        style: Get.textTheme.titleSmall?.copyWith(
                          fontWeight: .w500,
                          fontSize: FontSize.s12,
                        ),
                      ),
                    ],
                  ),
                ),
              ];
            },
            child: const AppIcon(icon: UiAssets.more),
          ),
        ],
      ),
    );
  }
}

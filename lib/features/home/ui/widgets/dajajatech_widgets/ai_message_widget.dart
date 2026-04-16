import 'package:dajajati/app/core/utils/extensions/date_time_extension.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/home/data/enum/ai_role.dart';
import 'package:dajajati/features/home/domain/entities/ai_message_entity.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AiMessageWidget extends StatelessWidget {
  final AiMessageEntity item;

  const AiMessageWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final bool isSender = item.role == AiRole.user;
    return Align(
      alignment: isSender
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: Container(
        padding: const .symmetric(horizontal: 16, vertical: 4),
        constraints: BoxConstraints(maxWidth: .7.w(context)),
        decoration: BoxDecoration(
          color: isSender ? Get.theme.colorScheme.primary : Get.theme.cardColor,
          borderRadius: .directional(
            topEnd: const .circular(12),
            topStart: const .circular(12),
            bottomStart: isSender ? const .circular(0) : const .circular(12),
            bottomEnd: isSender ? const .circular(12) : const .circular(0),
          ),
        ),
        child: Column(
          crossAxisAlignment: isSender ? .start : .end,
          spacing: 8,
          children: [
            Text(
              item.text,
              style: Get.textTheme.labelSmall?.copyWith(
                fontSize: FontSize.s16,
                fontWeight: .w400,
              ),
            ),
            Row(
              spacing: 4,
              mainAxisSize: .min,
              crossAxisAlignment: .start,
              children: [
                if (isSender) const AppIcon(icon: UiAssets.checked),
                Text(
                  DateTime.parse(item.createdAt).toLocal().getTime,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: FontSize.s12,
                    fontWeight: .w500,
                    color: Get.theme.colorScheme.tertiaryFixed,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

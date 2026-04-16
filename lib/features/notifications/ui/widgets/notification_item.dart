import 'package:dajajati/app/core/utils/extensions/date_time_extension.dart';
import 'package:dajajati/features/notifications/domain/entities/notification_entity.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationItem extends StatelessWidget {
  final NotificationEntity item;
  final void Function(NotificationEntity item) onTapNotification;

  const NotificationItem({
    super.key,
    required this.item,
    required this.onTapNotification,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => onTapNotification(item),
      child: Stack(
        alignment: AlignmentDirectional.topEnd,
        children: [
          Row(
            spacing: 16,
            crossAxisAlignment: .start,
            children: [
              // Container(
              //   width: 40,
              //   height: 40,
              //   padding: const .all(10),
              //   decoration: BoxDecoration(
              //     color: Get.theme.colorScheme.primaryFixedDim,
              //     shape: .circle,
              //   ),
              //   child: const AppIcon(icon: UiAssets.ticketSale),
              // ),
              Expanded(
                child: Column(
                  spacing: 6,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      item.title,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontWeight: .w700,
                        fontSize: FontSize.s16,
                      ),
                    ),
                    Text(
                      item.message,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s12,
                        fontWeight: .w400,
                        color: Get.theme.colorScheme.primaryFixed,
                      ),
                    ),
                    Text(
                      DateTime.parse(item.createdAt).toLocal().formatForNotification,
                      style: Get.textTheme.labelSmall?.copyWith(
                        fontSize: FontSize.s12,
                        fontWeight: .w400,
                        color: Get.theme.colorScheme.secondaryFixed,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (!item.read)
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.primaryContainer,
                shape: .circle,
                border: .all(
                  color: Get.theme.cardColor,
                  strokeAlign: BorderSide.strokeAlignInside,
                  width: 2,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

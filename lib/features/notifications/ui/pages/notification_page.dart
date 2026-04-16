import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/notifications/controllers/notification_controller.dart';
import 'package:dajajati/features/notifications/ui/widgets/notifications_list.dart';
import 'package:dajajati/features/shared/ui/widgets/app_bar/general_app_bar.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationPage extends GetView<NotificationController> {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GeneralAppBar(
        title: AppStrings.notifications.tr,
        actions: [
          PopupMenuButton(
            onSelected: (value) {
              if (value == 'MarkAllRead') {
                controller.markAllRead();
              }
            },
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  value: 'MarkAllRead',
                  child: Text(
                    AppStrings.readAllNotification.tr,
                    style: Get.textTheme.titleSmall?.copyWith(
                      fontSize: FontSize.s14,
                    ),
                  ),
                ),
              ];
            },
            position: .under,
            child: Container(
              width: 42,
              height: 42,
              padding: const .all(8),
              decoration: BoxDecoration(
                color: Get.theme.cardColor,
                shape: .circle,
              ),
              child: const AppIcon(icon: UiAssets.moreHoriz),
            ),
          ),
        ],
      ),
      body: const NotificationsList(),
    );
  }
}

import 'dart:developer';

import 'package:dajajati/app/core/services/app_icon_service.dart';
import 'package:dajajati/features/notifications/data/enum/notification_type.dart';
import 'package:dajajati/features/notifications/domain/entities/notification_entity.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:get/get.dart';

Future<T> handleRepoData<T>(Future<T> Function() handleData) async {
  try {
    return await handleData();
  } catch (e, stackTrace) {
    log(e.toString());
    log(stackTrace.toString());
    rethrow;
  }
}

void onTapNotificationPayload({
  required NotificationType type,
  required NotificationPaylodEntity payload,
}) {
  switch (type) {
    case NotificationType.product:
      Get.toNamed(
        AppRoutes.productRoute,
        arguments: {'id': payload.id, 'isOffer': false},
      );
    case NotificationType.order:
      Get.toNamed(AppRoutes.orderDetailsRoute, arguments: payload.id);
    case NotificationType.offer:
      Get.toNamed(
        AppRoutes.productRoute,
        arguments: {'id': payload.id, 'isOffer': true},
      );
    case NotificationType.appIcon:
      AppIconService.changeIcon(iconName: payload.name);
    case NotificationType.other:
      return;
  }
}

import 'package:dajajati/ui/app_routes.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class OrderNotificationService {
  static const MethodChannel _channel = MethodChannel(
    'order_notification_channel',
  );

  static Future<void> show({
    required int orderID,
    required String title,
    required String title1,
    required int progress,
    required bool isPickup,
  }) async {
    await _channel.invokeMethod('showOrderNotification', {
      'title': title,
      'title1': title1,
      'progress': progress,
      'id': orderID,
      'isPickup': isPickup,
    });
  }

  static Future<void> update({
    required int orderID,
    String? title,
    String? title1,
    int? progress,
    bool? isPickup,
  }) async {
    await _channel.invokeMethod('updateOrderNotification', {
      if (title != null) 'title': title,
      if (title1 != null) 'title1': title1,
      if (progress != null) 'progress': progress,
      'id': orderID,
      if (isPickup != null) 'isPickup': isPickup,
    });
  }

  static Future<void> cancel({required int orderID}) async {
    await _channel.invokeMethod('cancelOrderNotification', {'id': orderID});
  }

  static Future<int?> getLaunchOrderId() async {
    final id = await _channel.invokeMethod<int?>('getLaunchOrderId');
    return id;
  }

  static Future<void> listenForNotifications() async {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onNotificationTap') {
        final id = call.arguments;
        if (id != null && id != -1) {
          Get.toNamed(AppRoutes.orderDetailsRoute, arguments: id);
        }
      }
    });
  }
}

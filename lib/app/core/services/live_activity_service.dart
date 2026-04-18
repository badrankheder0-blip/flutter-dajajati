import 'dart:io';

import 'package:flutter/services.dart';

/// Data model for order Live Activity — matches iOS LiveActivityWidgetAttributes.ContentState
class OrderLiveActivityData {
  final int orderId;
  final String title;
  final String title1;
  final int progress;
  final bool isPickup;

  const OrderLiveActivityData({
    required this.orderId,
    required this.title,
    required this.title1,
    required this.progress,
    required this.isPickup,
  });

  Map<String, dynamic> toMap() => {
        'orderId': orderId,
        'title': title,
        'title1': title1,
        'progress': progress,
        'isPickup': isPickup,
      };

  OrderLiveActivityData copyWith({
    int? orderId,
    String? title,
    String? title1,
    int? progress,
    bool? isPickup,
  }) {
    return OrderLiveActivityData(
      orderId: orderId ?? this.orderId,
      title: title ?? this.title,
      title1: title1 ?? this.title1,
      progress: progress ?? this.progress,
      isPickup: isPickup ?? this.isPickup,
    );
  }

  @override
  String toString() =>
      'OrderLiveActivityData(orderId: $orderId, title: $title, title1: $title1, progress: $progress, isPickup: $isPickup)';
}

/// Service for managing iOS Live Activities via MethodChannel.
///
/// Maps to the Android order_notification_channel:
///   - startLiveActivity   → showOrderNotification
///   - updateLiveActivity  → updateOrderNotification
///   - endLiveActivity     → cancelOrderNotification
class LiveActivityService {
  static const _channel = MethodChannel('liveActivityChannel');

  /// Callback for when user taps a Live Activity (deep link with order_id)
  Function(int orderId)? onNotificationTap;

  /// Callback for when the ActivityKit push token is updated
  Function(int orderId, String pushToken)? onPushTokenUpdate;

  LiveActivityService() {
    _channel.setMethodCallHandler(_handleMethodCall);
  }

  /// Handle incoming method calls from native (deep link taps, push token updates)
  Future<dynamic> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case 'onNotificationTap':
        final orderId = call.arguments as int?;
        if (orderId != null && orderId > 0) {
          print('[LiveActivityService] onNotificationTap: orderId=$orderId');
          onNotificationTap?.call(orderId);
        }
        break;

      case 'onPushTokenUpdate':
        final args = call.arguments as Map?;
        if (args != null) {
          final orderId = args['orderId'] as int?;
          final pushToken = args['pushToken'] as String?;
          if (orderId != null && pushToken != null) {
            print(
                '[LiveActivityService] onPushTokenUpdate: orderId=$orderId, token=${pushToken.substring(0, 16)}...');
            onPushTokenUpdate?.call(orderId, pushToken);
          }
        }
        break;
    }
  }

  /// Start a new Live Activity for an order.
  /// If one already exists for this orderId, it will be updated instead.
  Future<bool> startLiveActivity({
    required OrderLiveActivityData data,
  }) async {
    if (!Platform.isIOS) return false;

    try {
      print('[LiveActivityService] startLiveActivity: $data');
      final result =
          await _channel.invokeMethod('startLiveActivity', data.toMap());
      return result == true;
    } on PlatformException catch (e) {
      print('[LiveActivityService] startLiveActivity error: ${e.message}');
      return false;
    } catch (e) {
      print('[LiveActivityService] startLiveActivity unexpected error: $e');
      return false;
    }
  }

  /// Update an existing Live Activity. Only non-null fields are updated.
  Future<bool> updateLiveActivity({
    required OrderLiveActivityData data,
  }) async {
    if (!Platform.isIOS) return false;

    try {
      print('[LiveActivityService] updateLiveActivity: $data');
      final result =
          await _channel.invokeMethod('updateLiveActivity', data.toMap());
      return result == true;
    } on PlatformException catch (e) {
      print('[LiveActivityService] updateLiveActivity error: ${e.message}');
      return false;
    } catch (e) {
      print('[LiveActivityService] updateLiveActivity unexpected error: $e');
      return false;
    }
  }

  /// End a Live Activity by orderId.
  /// Shows the "delivered" state briefly before auto-dismissing.
  Future<bool> endLiveActivity({required int orderId}) async {
    if (!Platform.isIOS) return false;

    try {
      print('[LiveActivityService] endLiveActivity: orderId=$orderId');
      final result = await _channel
          .invokeMethod('endLiveActivity', {'orderId': orderId});
      return result == true;
    } on PlatformException catch (e) {
      print('[LiveActivityService] endLiveActivity error: ${e.message}');
      return false;
    } catch (e) {
      print('[LiveActivityService] endLiveActivity unexpected error: $e');
      return false;
    }
  }

  /// Get the orderId if the app was launched by tapping a Live Activity (cold start).
  Future<int?> getLaunchOrderId() async {
    if (!Platform.isIOS) return null;

    try {
      final result = await _channel.invokeMethod('getLaunchOrderId');
      if (result != null && result is int && result > 0) {
        print('[LiveActivityService] getLaunchOrderId: $result');
        return result;
      }
      return null;
    } catch (e) {
      print('[LiveActivityService] getLaunchOrderId error: $e');
      return null;
    }
  }
}

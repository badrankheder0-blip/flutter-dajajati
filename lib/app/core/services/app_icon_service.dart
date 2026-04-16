import 'dart:io';

import 'package:flutter/services.dart';

class AppIconService {
  static const _channel = MethodChannel('dynamic_icon_channel');

  static Future<void> changeIcon({String? iconName}) async {
    final icons = [
      'AppIcon',
      'AppIconAngry',
      'AppIconBroken',
      'AppIconSad',
      'AppIconFire',
    ];
    try {
      await _channel.invokeMethod(
        'changeIcon',
        Platform.isIOS ? iconName : {'icon': iconName, 'icons': icons},
      );
    } catch (e) {
      throw Exception('Failed to change app icon: $e');
    }
  }
}

import 'package:another_flushbar/flushbar.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showSuccessSnackBar(
  final String body, {
  final Color? color,
  final Duration? duration,
  final FlushbarPosition? position,
}) {
  Flushbar(
    // title: title,
    message: body,
    dismissDirection: FlushbarDismissDirection.HORIZONTAL,
    duration: duration ?? const Duration(seconds: 3),
    backgroundColor: color ?? const Color(0xFFDAF8E6),
    flushbarPosition: position ?? FlushbarPosition.TOP,
    borderRadius: BorderRadius.circular(10),
    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
    barBlur: 0,
    flushbarStyle: FlushbarStyle.GROUNDED,
    isDismissible: true,
    messageText: Row(
      mainAxisAlignment: .start,
      spacing: 10,
      children: [
        const Icon(Icons.check_circle, color: Color(0xFF22AD5C)),
        Flexible(
          child: Text(
            body,
            style: Get.textTheme.titleSmall?.copyWith(
              fontSize: FontSize.s14,
              color: Get.theme.colorScheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
    margin: const .all(24),
  ).show(_getNavigatorContext());
}

BuildContext _getNavigatorContext() {
  return AppRoutes.navigatorKey.currentContext!;
}

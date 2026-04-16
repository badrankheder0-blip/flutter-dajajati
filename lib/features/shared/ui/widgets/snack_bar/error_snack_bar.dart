import 'package:another_flushbar/flushbar.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showErrorSnackBar(
  // final String title,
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
    backgroundColor: color ?? Get.theme.colorScheme.error,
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
        SizedBox(
          width: 20,
          height: 20,
          child: AppIcon(
            icon: UiAssets.error,
            fit: .cover,
            color: Get.theme.colorScheme.onPrimary,
          ),
        ),
        Flexible(
          child: Text(
            body,
            style: Get.textTheme.titleSmall?.copyWith(
              fontSize: FontSize.s14,
              color: Get.theme.colorScheme.onPrimary,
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

import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationSectionItem extends StatelessWidget {
  final String title;

  const NotificationSectionItem({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.w(context),
      color: Get.theme.scaffoldBackgroundColor,
      margin: const .only(bottom: 16),
      padding: const .symmetric(vertical: 5),
      child: Text(
        title,
        style: Get.textTheme.labelSmall?.copyWith(
          fontSize: FontSize.s16,
          fontWeight: .w400,
        ),
      ),
    );
  }
}

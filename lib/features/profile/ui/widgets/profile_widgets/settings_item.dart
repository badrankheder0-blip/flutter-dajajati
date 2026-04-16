import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsItem extends StatelessWidget {
  final String title;
  final String icon;
  final Color? iconColor;
  final void Function()? onTap;

  const SettingsItem({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 24),
        child: Row(
          spacing: 16,
          children: [
            AppIcon(icon: icon, color: iconColor),
            Expanded(
              child: Text(
                title.tr,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: FontSize.s16,
                  fontWeight: .w400,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 20),
          ],
        ),
      ),
    );
  }
}

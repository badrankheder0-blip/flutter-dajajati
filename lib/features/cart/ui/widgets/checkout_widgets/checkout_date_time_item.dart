import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutDateTimeItem extends StatelessWidget {
  final String icon;
  final String text;
  final void Function()? onTap;

  const CheckoutDateTimeItem({
    super.key,
    required this.icon,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 9,
          horizontal: 7,
        ).add(const .directional(end: 32)),
        decoration: BoxDecoration(
          color: Get.theme.inputDecorationTheme.fillColor,
          borderRadius: .circular(4),
        ),
        child: Row(
          spacing: 9,
          children: [
            AppIcon(icon: icon),
            Text(
              text,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w700,
                fontSize: FontSize.s14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

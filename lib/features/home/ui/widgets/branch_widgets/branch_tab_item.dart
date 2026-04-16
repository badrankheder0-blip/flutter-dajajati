import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BranchTabItem extends StatelessWidget {
  final bool active;
  final bool isLast;
  final String title;
  final String icon;

  const BranchTabItem({
    super.key,
    required this.active,
    required this.isLast,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Tab(
      height: 40,
      child: Container(
        padding: const .symmetric(vertical: 6, horizontal: 12),
        margin: isLast ? null : const .directional(end: 8),
        decoration: BoxDecoration(
          color: active ? Get.theme.colorScheme.primary : Get.theme.cardColor,
          border: active
              ? null
              : .all(color: Get.theme.colorScheme.tertiaryContainer),
          borderRadius: .circular(8),
        ),
        child: Row(
          spacing: 8,
          children: [
            Image.asset(icon, width: 25, height: 25),
            Text(
              title,
              style: Get.textTheme.labelSmall?.copyWith(
                fontSize: FontSize.s14,
                fontWeight: active ? .w700 : .w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

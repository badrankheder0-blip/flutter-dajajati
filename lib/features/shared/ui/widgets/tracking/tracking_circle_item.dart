import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrackingCircleItem extends StatelessWidget {
  final String icon;
  final bool isDone;

  const TrackingCircleItem({
    super.key,
    required this.icon,
    required this.isDone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      padding: const .all(4),
      decoration: BoxDecoration(
        shape: .circle,
        border: .all(color: Get.theme.colorScheme.tertiaryContainer),
      ),
      child: AppIcon(
        icon: icon,
        color: isDone
            ? Get.theme.colorScheme.primaryContainer
            : Get.theme.colorScheme.tertiaryFixed,
      ),
    );
  }
}

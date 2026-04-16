import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotInSearchWidget extends StatelessWidget {
  final String title;
  final String icon;

  const NotInSearchWidget({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 28,
        children: [
          const Spacer(),
          AppIcon(icon: icon),
          Text(
            title.tr,
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: FontSize.s22,
              fontWeight: .w700,
              color: Get.theme.colorScheme.tertiaryFixedDim,
            ),
          ),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}

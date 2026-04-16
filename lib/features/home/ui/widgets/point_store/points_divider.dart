import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PointsDivider extends StatelessWidget {
  const PointsDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      automaticallyImplyLeading: false,
      primary: false,
      pinned: true,
      actionsPadding: .zero,
      title: Column(
        crossAxisAlignment: .start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              AppStrings.replacePoints.tr,
              style: Get.textTheme.labelSmall?.copyWith(
                fontWeight: .w700,
                fontSize: FontSize.s16,
              ),
            ),
          ),
          Divider(
            height: 28,
            color: Get.theme.colorScheme.primary,
            thickness: 3,
          ),
        ],
      ),
    );
  }
}

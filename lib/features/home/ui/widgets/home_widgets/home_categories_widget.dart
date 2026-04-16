import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeCategoriesWidget extends StatelessWidget {
  const HomeCategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        AppStrings.whatWouldYouLikeToOrder.tr,
        style: Get.textTheme.labelSmall?.copyWith(
          fontSize: FontSize.s16,
          fontWeight: .w700,
        ),
      ),
    );
  }
}

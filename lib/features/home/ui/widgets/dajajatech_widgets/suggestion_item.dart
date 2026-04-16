import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuggestionItem extends StatelessWidget {
  final String title;
  const SuggestionItem({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.w(context),
      padding: const .symmetric(vertical: 15.5, horizontal: 10.5),
      decoration: BoxDecoration(
        color: Get.theme.inputDecorationTheme.fillColor?.withAlpha(13),
        borderRadius: .circular(12),
      ),
      child: Text(
        title,
        textAlign: .center,
        style: Get.textTheme.labelSmall?.copyWith(
          fontWeight: .w500,
          fontSize: FontSize.s12,
          color: Get.theme.colorScheme.inversePrimary,
        ),
      ),
    );
  }
}

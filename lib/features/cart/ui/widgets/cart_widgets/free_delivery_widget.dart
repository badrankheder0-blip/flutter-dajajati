import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/widget_extension.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FreeDeliveryWidget extends StatelessWidget {
  const FreeDeliveryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Get.theme.colorScheme.primary.withAlpha(30),
      margin: const .only(bottom: 20),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Padding(
            padding: const EdgeInsets.all(6.0),
            child: Text(
              AppStrings.youWillReceiveFreeDeliveryWhenTheCartValueReaches
                  .trParams({'value': '40,000'}),
              style: Get.textTheme.labelSmall?.copyWith(
                fontSize: FontSize.s9,
                fontWeight: .w700,
              ),
            ),
          ),
          LinearProgressIndicator(
            backgroundColor: Get.theme.dividerColor,
            value: .3,
          ),
        ],
      ),
    ).toSliver;
  }
}

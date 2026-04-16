import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ItemNotAvailableDialog extends StatelessWidget {
  final String message;

  const ItemNotAvailableDialog({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisSize: .min,
              children: [
                Text(
                  message,
                  textAlign: .center,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w500,
                    fontSize: FontSize.s16,
                    color: Get.theme.colorScheme.scrim,
                  ),
                ),
                20.verticalSpace,
                ElevatedButton(
                  onPressed: () {
                    Get.back(result: true);
                  },
                  child: Text(AppStrings.confirm.tr),
                ),
              ],
            ),
          ),
          PositionedDirectional(
            top: 0,
            start: -5,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Get.back(result: false),
            ),
          ),
        ],
      ),
    );
  }
}

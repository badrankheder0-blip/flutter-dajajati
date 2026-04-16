import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangeBranchDialog extends StatelessWidget {
  final dynamic Function() onTapConfirm;
  const ChangeBranchDialog({super.key, required this.onTapConfirm});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Stack(
        children: [
          Padding(
            padding: const .symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisSize: .min,
              spacing: 14,
              children: [
                Text(
                  AppStrings.changeBranchDescription.tr,
                  textAlign: .center,
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontWeight: .w500,
                    fontSize: FontSize.s16,
                  ),
                ),
                ElevatedButton(
                  onPressed: onTapConfirm,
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

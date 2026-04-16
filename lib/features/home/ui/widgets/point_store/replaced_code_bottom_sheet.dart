import 'dart:ui';

import 'package:dajajati/app/core/services/copy_service.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReplacedCodeBottomSheet extends StatelessWidget {
  final String code;
  const ReplacedCodeBottomSheet({super.key, required this.code});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 5,
          sigmaY: 5,
          tileMode: TileMode.mirror,
        ),
        enabled: true,
        blendMode: BlendMode.srcIn,
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  const Expanded(child: SizedBox.shrink()),
                  InkWell(
                    onTap: () => Get.back(),
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Get.theme.colorScheme.outline,
                        shape: .circle,
                        boxShadow: [
                          BoxShadow(
                            color: Get.theme.cardColor.withAlpha(64),
                            offset: const Offset(0, 4),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.close, size: 28),
                    ),
                  ),
                  28.verticalSpace,
                ],
              ),
            ),
            Container(
              width: 1.w(context),
              padding: const .all(18),
              decoration: BoxDecoration(
                color: Get.theme.cardColor,
                borderRadius: const .vertical(top: .circular(12)),
              ),
              child: Column(
                mainAxisSize: .min,
                children: [
                  Text(
                    AppStrings.createCodeTitle.tr,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s16,
                      fontWeight: .w500,
                    ),
                  ),
                  12.verticalSpace,
                  Text(
                    AppStrings.createCodeDescription.tr,
                    textAlign: .center,
                    style: Get.textTheme.labelSmall?.copyWith(
                      fontSize: FontSize.s14,
                      fontWeight: .w500,
                      color: Get.theme.colorScheme.secondaryContainer,
                    ),
                  ),
                  24.verticalSpace,
                  ElevatedButton(
                    onPressed: () {
                      CopyService.copyToClipboard(text: code);
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Get.theme.colorScheme.primary.withAlpha(40),
                      ),
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(borderRadius: .circular(12)),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        const SizedBox.shrink(),
                        Text(
                          code,
                          textDirection: .ltr,
                          style: Get.textTheme.labelSmall?.copyWith(
                            fontSize: FontSize.s15,
                            fontWeight: .w500,
                          ),
                        ),
                        const AppIcon(icon: UiAssets.copy),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

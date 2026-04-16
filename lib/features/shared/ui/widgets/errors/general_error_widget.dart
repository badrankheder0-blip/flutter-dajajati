import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/configs.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GeneralErrorWidget extends StatelessWidget {
  final String error;
  final TextDirection? textDirection;

  const GeneralErrorWidget({
    super.key,
    required this.error,
    this.textDirection,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .only(top: 6),
      child: Directionality(
        textDirection: (Configs.isArabic ? .rtl : .ltr),
        child: Row(
          crossAxisAlignment: .start,
          spacing: 6,
          children: [
            const AppIcon(icon: UiAssets.error),
            Expanded(
              child: Text(
                error,
                maxLines: 2,
                overflow: .ellipsis,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontWeight: .w400,
                  fontSize: FontSize.s13,
                  color: Get.theme.colorScheme.error,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

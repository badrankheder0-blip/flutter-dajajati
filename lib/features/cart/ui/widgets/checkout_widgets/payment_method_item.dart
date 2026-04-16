import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentMethodItem extends StatelessWidget {
  const PaymentMethodItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 33),
      child: Column(
        spacing: 8,
        children: [
          const AppIcon(icon: UiAssets.wallet),
          Text(
            AppStrings.cash.tr,
            style: Get.textTheme.labelSmall?.copyWith(
              fontWeight: .w400,
              fontSize: FontSize.s14,
              color: Get.theme.colorScheme.secondaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

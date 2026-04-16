import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutHeaderContainer extends StatelessWidget {
  final String title;
  final bool withAddressButton;
  final void Function()? onTapAddress;

  const CheckoutHeaderContainer({
    super.key,
    required this.title,
    this.withAddressButton = false,
    this.onTapAddress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 8, vertical: 4),
      width: 1.w(context),
      color: Get.theme.colorScheme.primary.withAlpha(16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Get.textTheme.labelSmall?.copyWith(
                fontSize: FontSize.s14,
                fontWeight: .w500,
              ),
            ),
          ),
          if (withAddressButton)
            InkWell(
              onTap: onTapAddress,
              splashColor: Colors.transparent,
              child: Text(
                AppStrings.changeOfDeliveryAddress.tr,
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: FontSize.s10,
                  fontWeight: .w400,
                  color: Get.theme.colorScheme.primaryContainer,
                  decoration: .underline,
                  decorationColor: Get.theme.colorScheme.primaryContainer,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

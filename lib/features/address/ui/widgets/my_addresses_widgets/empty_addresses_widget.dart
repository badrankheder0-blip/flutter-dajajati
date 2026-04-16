import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmptyAddressesWidget extends StatelessWidget {
  const EmptyAddressesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          const AppIcon(icon: UiAssets.emptyAddress),
          28.verticalSpace,
          Text(
            AppStrings.addAddress.tr,
            style: Get.textTheme.labelSmall?.copyWith(
              fontWeight: .w700,
              fontSize: FontSize.s22,
            ),
          ),
          Text(
            AppStrings.addAddressDescription.tr,
            style: Get.textTheme.labelSmall?.copyWith(
              fontWeight: .w500,
              fontSize: FontSize.s15,
              color: Get.theme.colorScheme.tertiaryFixedDim,
            ),
          ),
        ],
      ),
    );
  }
}

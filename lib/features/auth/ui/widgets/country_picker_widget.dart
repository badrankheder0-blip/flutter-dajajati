import 'package:dajajati/app/core/utils/extensions/design_extension.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CountryPickerWidget extends StatelessWidget {
  final String flag;
  final String countryCode;
  final void Function()? onTap;

  const CountryPickerWidget({
    super.key,
    required this.flag,
    required this.countryCode,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: .min,
        children: [
          16.horizontalSpace,
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(23),
            child: Image.asset(
              flag,
              width: 23,
              height: 23,
              fit: BoxFit.cover,
              package: 'fl_country_code_picker',
            ),
          ),
          4.horizontalSpace,
          const Icon(Icons.keyboard_arrow_down),
          4.horizontalSpace,
          Text(
            '($countryCode)',
            style: Get.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: FontSize.s16,
              color: Get.theme.colorScheme.secondaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

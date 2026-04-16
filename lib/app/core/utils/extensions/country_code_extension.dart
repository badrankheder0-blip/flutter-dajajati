import 'package:dajajati/app/core/translation/app_strings.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/ui/font_size.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

FlCountryCodePicker getCountryCodeStyle({bool showSearchAndDialCode = true}) {
  return FlCountryCodePicker(
    countryTextStyle: Get.textTheme.titleLarge!.copyWith(
      fontSize: FontSize.s14,
      fontWeight: FontWeight.w700,
    ),
    dialCodeTextStyle: Get.textTheme.titleLarge!.copyWith(
      fontSize: FontSize.s14,
      fontWeight: FontWeight.w500,
    ),
    favorites: ['SY'],
    showDialCode: showSearchAndDialCode,
    showSearchBar: showSearchAndDialCode,
    searchBarTextStyle: Get.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w500,
      fontSize: FontSize.s16,
    ),
    searchBarDecoration: InputDecoration(
      filled: true,
      fillColor: Get.theme.inputDecorationTheme.fillColor,
      hintText: AppStrings.searchByCountryOrPostalCode.tr,
      prefixIcon: const Padding(
        padding: EdgeInsets.all(12.0),
        child: AppIcon(icon: UiAssets.search),
      ),
    ),
    title: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8.0),
      child: Text(
        '${AppStrings.selectCountry.tr} :',
        style: Get.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w500,
          fontSize: FontSize.s16,
        ),
      ),
    ),
  );
}

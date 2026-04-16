import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';

extension CurrencyExtension on num {
  String get formatCurrency => NumberFormat.currency(
    locale: Get.locale?.languageCode ?? 'en',
    decimalDigits: this is double && this != toInt() ? 2 : 0,
    name: AppStrings.sp.tr,
    symbol: AppStrings.sp.tr,
  ).format(this);
}

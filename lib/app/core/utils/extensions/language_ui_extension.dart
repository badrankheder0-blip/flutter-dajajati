import 'package:flutter/material.dart';
import 'package:dajajati/ui/configs.dart';

extension TextAlignFromLang on String {
  TextAlign startsWithArabic() {
    // Get first non-space character
    final firstChar = trim().characters.first;

    // Arabic Unicode range: 0600–06FF, also extended Arabic (0750–077F, 08A0–08FF)
    final arabicRegex = RegExp(r'^[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF]');

    return arabicRegex.hasMatch(firstChar)
        ? Configs.isArabic
              ? TextAlign.start
              : TextAlign.end
        : Configs.isArabic
        ? TextAlign.end
        : TextAlign.start;
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'languages/ar.dart';
import 'languages/en.dart';

/// This class provides all the translations used in the app.
/// It extends GetX's [Translations] class and overrides the [keys] getter,
/// which returns a map of supported locale codes to their translation maps.
class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    // English translations.
    'en': en,

    // Arabic translations.
    'ar': ar,
  };

  /// The default language code to use when the device language
  /// is not supported or cannot be detected.
  static const defaultLanguage = 'ar';

  /// List of supported language names displayed to the user.
  /// The order should correspond exactly to [languagesCodes] and [locales].
  static const languages = ['العربية', 'English'];

  /// List of supported language codes corresponding to the languages.
  /// The order must match [languages] and [locales].
  static const languagesCodes = ['ar', 'en'];

  /// List of supported [Locale] objects used by the app for localization.
  /// The order must correspond with [languages] and [languagesCodes].
  static const locales = [Locale('ar'), Locale('en')];

  /// List of language codes that require Right-to-Left (RTL) layout.
  /// Used to determine text direction and UI mirroring.
  static const rtlLanguages = ['ar'];

  /// Returns the device's current language code if it is supported,
  /// otherwise returns the [defaultLanguage].
  /// Uses [Platform.localeName] and extracts the first two characters (language code).
  static String getDeviceLanguage() {
    final languageCode = Platform.localeName.substring(0, 2);
    return languagesCodes.contains(languageCode)
        ? languageCode
        : defaultLanguage;
  }
}

import 'package:dajajati/app/core/http/dio_client.dart';
import 'package:dajajati/app/core/services/shared_prefs_service.dart';
import 'package:dajajati/app/core/translation/app_translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';

/// Controller for managing the application's current language.
/// It handles reading from storage, updating the app's locale,
/// and setting language headers for network requests.
class LanguageController extends GetxController {
  /// Reactive variable holding the current language code.
  /// Initialized with the default language from AppTranslations.
  var lang = AppTranslations.defaultLanguage.obs;

  @override
  void onInit() {
    super.onInit();
    // Defer async initialization to a microtask to avoid race conditions.
    Future.microtask(() => _init());
  }

  /// Initializes the controllers by:
  /// - Reading saved language from SharedPreferences.
  /// - Falling back to device language if not found.
  /// - Updating Dio headers and the app's locale accordingly.
  void _init() async {
    final currentLang =
        Get.find<SharedPrefsService>().getCurrentLanguage() ??
        AppTranslations
            .defaultLanguage; // We can use getDeviceLanguage() method.

    // Set the language header for all HTTP requests.
    Get.find<DioClient>().setHeader('accept-language', currentLang);

    // Update the app's locale.
    Get.updateLocale(Locale(currentLang));

    // Init jiffy locale
    await Jiffy.setLocale(currentLang);

    _setNativeLanguage(currentLang);

    // Update the reactive language variable.
    lang.value = currentLang;
  }

  /// Changes the app's language to the given [value].
  /// Also updates:
  /// - Dio request headers.
  /// - Saved preferences.
  /// - The app's active locale.
  Future<void> setLanguage(String value) async {
    // Update HTTP client language header.
    Get.find<DioClient>().setHeader('accept-language', value);

    // Persist the selected language.
    await Get.find<SharedPrefsService>().setCurrentLanguage(value);

    // Update date/time formatting in Jiffy.
    await Jiffy.setLocale(value);

    // Update the app's locale
    Get.updateLocale(Locale(value));

    _setNativeLanguage(value);

    // Update the reactive language variable
    lang.value = value;

    Get.forceAppUpdate();
  }

  Future<void> _setNativeLanguage(String lang) async {
    await const MethodChannel('app_language').invokeMethod('setLanguage', lang);
  }

  @override
  void onClose() {
    lang.close();
    super.onClose();
  }
}

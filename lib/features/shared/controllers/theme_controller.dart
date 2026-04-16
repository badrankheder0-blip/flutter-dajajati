import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dajajati/app/core/services/shared_prefs_service.dart';
import 'package:dajajati/app/core/utils/theme_utils.dart';

/// Controller to manage theme mode (light, dark, or system) using GetX.
///
/// - Reads and saves the user's theme preference.
/// - Applies the selected theme globally via GetX.
class ThemeController extends GetxController {
  /// Observable theme mode (reactive).
  /// Can be ThemeMode.light, ThemeMode.dark, or ThemeMode.system.
  var theme = ThemeMode.system;

  @override
  void onInit() {
    super.onInit();
    _init(); // Load theme preference on controllers initialization.
  }

  /// Initializes the theme from saved preferences.
  /// Converts saved string to ThemeMode and applies it via GetX.
  void _init() {
    // Get the saved theme string from shared preferences.
    final currentTheme = Get.find<SharedPrefsService>().getCurrentTheme();

    // Convert it to a ThemeMode enum.
    final themeMode = ThemeUtils.convertStringToThemeMode(currentTheme);

    // Update the reactive variable.
    theme = themeMode;

    // Apply the theme globally.
    Get.changeThemeMode(themeMode);

    Get.forceAppUpdate();
  }

  /// Sets the theme, updates preferences, and applies it globally.
  ///
  /// [themeMode] is the new theme to be applied (light, dark, or system).
  void setTheme(String currentTheme) {
    // Convert it to a ThemeMode enum.
    final themeMode = ThemeUtils.convertStringToThemeMode(currentTheme);

    // Apply theme immediately.
    Get.changeThemeMode(themeMode);

    // Save the theme mode as a string to shared preferences.
    Get.find<SharedPrefsService>().setCurrentTheme(
      ThemeUtils.convertThemeModeToString(themeMode),
    );

    // Update the reactive variable.
    theme = themeMode;
    update(['themeMode']);
  }
}

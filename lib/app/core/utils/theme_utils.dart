import 'package:flutter/material.dart';

/// Utility class for converting between [ThemeMode] enum values
/// and their string representations for persistence or display.
class ThemeUtils {
  // String constants used for representing theme modes in storage (e.g. SharedPreferences).
  static const String _themeSystem = 'system';
  static const String _themeLight = 'light';
  static const String _themeDark = 'dark';

  // Private constructor to prevent instantiation of this utility class.
  ThemeUtils._();

  /// Converts a [ThemeMode] enum to its corresponding string representation.
  /// Useful for saving the theme mode as a string in persistent storage.
  ///
  /// Examples:
  /// - ThemeMode.system  -> 'system'
  /// - ThemeMode.light   -> 'light'
  /// - ThemeMode.dark    -> 'dark'
  static String convertThemeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.system:
        return _themeSystem;
      case ThemeMode.light:
        return _themeLight;
      case ThemeMode.dark:
        return _themeDark;
    }
  }

  /// Converts a string representation of a theme mode back into a [ThemeMode] enum.
  /// If the string is invalid or unknown, defaults to [ThemeMode.system].
  ///
  /// Examples:
  /// - 'system'  -> ThemeMode.system
  /// - 'light'   -> ThemeMode.light
  /// - 'dark'    -> ThemeMode.dark
  /// - anything else -> ThemeMode.system (default fallback)
  static ThemeMode convertStringToThemeMode(String? string) {
    switch (string) {
      case _themeSystem:
        return ThemeMode.system;
      case _themeLight:
        return ThemeMode.light;
      case _themeDark:
        return ThemeMode.dark;
      default:
        return ThemeMode.light; // Default fallback for unknown strings.
    }
  }
}

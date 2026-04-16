import 'package:flutter/material.dart';

extension ThemeExtension on ThemeData {
  bool get isDarkTheme {
    return brightness == Brightness.dark;
  }
}

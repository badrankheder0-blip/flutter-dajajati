import 'package:flutter/material.dart';
import 'package:dajajati/ui/font_size.dart';

import '../ui_constants.dart';

final base = ThemeData.dark();

/// Primary brand color used in the app's theme or main elements.
const _primaryColor = Color(0xFFBF9E68);

/// On Primary Color used for content (text/icons) that sits on top of the primary color.
const _onPrimaryColor = Color(0xFFFFFFFF);

/// Secondary brand color used for accents, highlights, or supporting UI elements.
const _secondaryColor = Color(0xFFFEF8F0);

/// Surface color used as a background for UI elements like cards, sheets, and menus.
const _surfaceColor = Color(0xFF404042);

/// Color used for content (text/icons) that sits on top of the surface color.
const _onSurfaceColor = Color(0xFFFFFFFF);

/// Color used for hint text in form fields, input placeholders or secondary text.
const _hintColor = Color(0xFF989EA1);

/// Color used for errors texts and errors borders.
const _errorColor = Color(0xFFEC5757);

/// Color used for dividers.
const _dividerColor = Color(0xFFFEF8F0);

/// Color for Cards
const _cardColor = Color(0xFF333333);

/// Color Primary Use for All theme as a background for UI elements like buttons, filters, and menus.
const _primaryBackgroundColor = Color(0xFF2A3B3A);

/// Color Secondary 400
const _secondaryColor400 = Color(0xFFD7B57D);

/// Color For Success
const _successColor = Color(0xFF4BAD67);

/// Color For Payment
const _paymentColor = Color(0xFF97CDFC);

const _navigatorColorDesktop = Color(0xFF243B3A);

/// Color For Data Table Header
const _dataTableHeaderColor = Color(0xFFF6F9F8);

const _shadowColor = Color(0xFF000000);

final _textTheme = base.textTheme.apply(
  fontFamily: UiConstants.mainFontFamily,
  displayColor: _onSurfaceColor,
  bodyColor: _onSurfaceColor,
);

final _primaryTextTheme = base.primaryTextTheme.apply(
  fontFamily: UiConstants.mainFontFamily,
);

final darkTheme = base.copyWith(
  brightness: Brightness.dark,
  colorScheme: const ColorScheme.dark(
    primary: _primaryColor,
    onPrimary: _onPrimaryColor,
    secondary: _secondaryColor,
    error: _errorColor,
    surface: _surfaceColor,
    onSurface: _onSurfaceColor,
    primaryFixed: _primaryBackgroundColor,
    secondaryFixed: _secondaryColor400,
    primaryContainer: _successColor,
    secondaryContainer: _paymentColor,
    surfaceContainerHighest: _navigatorColorDesktop,
    surfaceContainerHigh: _dataTableHeaderColor,
  ),
  primaryColor: _primaryColor,
  shadowColor: _shadowColor,
  scaffoldBackgroundColor: _surfaceColor,
  hintColor: _hintColor,
  dividerColor: _dividerColor,
  textTheme: _textTheme,
  primaryTextTheme: _primaryTextTheme,
  appBarTheme: AppBarTheme(
    centerTitle: true,
    scrolledUnderElevation: 0,
    backgroundColor: _cardColor,
    titleTextStyle: _textTheme.titleLarge?.copyWith(
      fontSize: FontSize.s20,
      fontWeight: FontWeight.w500,
      color: _onSurfaceColor,
    ),
    iconTheme: const IconThemeData(color: _onSurfaceColor),
  ),
  navigationBarTheme: NavigationBarThemeData(
    elevation: 0,
    indicatorColor: _primaryColor.withAlpha(30),
    iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
      if (states.contains(WidgetState.selected)) {
        return const IconThemeData(color: _primaryColor);
      }
      return const IconThemeData(color: _dividerColor);
    }),
    labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
      const defaultTextStyle = TextStyle(
        color: _onSurfaceColor,
        fontSize: FontSize.s14,
        fontWeight: FontWeight.w600,
      );
      if (states.contains(WidgetState.selected)) {
        return defaultTextStyle.copyWith(color: _primaryColor);
      }
      return defaultTextStyle;
    }),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.transparent,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UiConstants.dimensionBorderRadius),
      borderSide: const BorderSide(color: _dividerColor),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UiConstants.dimensionBorderRadius),
      borderSide: const BorderSide(color: _dividerColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UiConstants.dimensionBorderRadius),
      borderSide: const BorderSide(color: _dividerColor),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UiConstants.dimensionBorderRadius),
      borderSide: const BorderSide(color: _errorColor, width: 1),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UiConstants.dimensionBorderRadius),
      borderSide: const BorderSide(color: _errorColor, width: 2),
    ),
    hintStyle: _textTheme.titleSmall?.copyWith(
      fontSize: FontSize.s14,
      color: _dividerColor,
    ),
    errorStyle: _textTheme.titleLarge?.copyWith(
      fontWeight: FontWeight.w400,
      fontSize: FontSize.s12,
      color: _errorColor,
    ),
    errorMaxLines: 2,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: _primaryColor,
      foregroundColor: _onPrimaryColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UiConstants.dimensionBorderRadius),
      ),
      textStyle: _textTheme.labelLarge?.copyWith(
        fontSize: FontSize.s16,
        fontWeight: FontWeight.w600,
      ),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 32),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: _onSurfaceColor,
      elevation: 0,
      side: const BorderSide(color: _primaryColor),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UiConstants.dimensionBorderRadius),
      ),
      textStyle: _textTheme.labelLarge?.copyWith(
        fontSize: FontSize.s16,
        fontWeight: FontWeight.w600,
      ),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 32),
    ),
  ),
  dividerTheme: const DividerThemeData(color: _dividerColor, thickness: 0.5),
  cardColor: _cardColor,
  tabBarTheme: TabBarThemeData(
    dividerColor: _dividerColor,
    overlayColor: const WidgetStatePropertyAll(_cardColor),
    labelColor: _primaryColor,
    unselectedLabelColor: _onSurfaceColor,
    labelStyle: _textTheme.titleSmall?.copyWith(
      fontSize: FontSize.s14,
      fontWeight: FontWeight.w600,
      color: _primaryColor,
    ),
    unselectedLabelStyle: _textTheme.titleSmall?.copyWith(
      fontSize: FontSize.s14,
      fontWeight: FontWeight.w600,
    ),
  ),
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith<Color>((state) {
      if (state.contains(WidgetState.selected)) {
        return _primaryColor;
      }
      return _onSurfaceColor;
    }),
    trackColor: const WidgetStatePropertyAll(Colors.transparent),
    trackOutlineColor: WidgetStateProperty.resolveWith<Color>((state) {
      if (state.contains(WidgetState.selected)) {
        return _primaryColor;
      }
      return _hintColor;
    }),
  ),
);

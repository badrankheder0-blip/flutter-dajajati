import 'package:flutter/material.dart';
import 'package:dajajati/ui/font_size.dart';

import '../ui_constants.dart';

final base = ThemeData.light();

/// Primary brand color used in the app's theme or main elements.
const _primaryColor = Color(0xFFFFF200);

/// On Primary Color used for content (text/icons) that sits on top of the primary color.
const _onPrimaryColor = Color(0xFFFFFFFF);

/// Secondary brand color used for accents, highlights, or supporting UI elements.
const _secondaryColor = Color(0xFF000000);

/// Surface color used as a background for UI elements like cards, sheets, and menus.
const _surfaceColor = Color(0xFFF8F8F8);

/// Color used for content (text/icons) that sits on top of the surface color.
const _onSurfaceColor = Color(0xFF231F20);

/// Color used for hint text in form fields, input placeholders or secondary text.
const _hintColor = Color(0xFF0D1217);

/// Color used for errors texts and errors borders.
const _errorColor = Color(0xFFCF2E2E);

/// Color used for dividers.
const _dividerColor = Color(0xFFE8E8E8);

/// Color used for Stroke.
const _strokeColor = Color(0xFFE9EAEB);

/// Color used for Shadow.
const _shadowColor = Color(0xFF0D0A2C);

/// Color used for Fonts/Secondary.
const _fontsSecondary = Color(0xFF0D1217);

/// Color used for Card Color.
const _cardColor = Color(0xFFFFFFFF);

const _filedColor = Color(0x0D1F2A37);

/// Color used for Fonts/Grey.
const _fontsGrey = Color(0xFF697079);

/// Color used for Fonts2/Grey.
const _fontsGrey2 = Color(0xFF9C9C9C);

/// Color used for Fonts3/Grey.
const _fontsGrey3 = Color(0xFF6F6F6F);

/// Color used for Disable Items.
const _disableColor = Color(0xFFABABAB);

/// Color used for Icon/Grey.
const _iconGrey = Color(0xFFDBD6CE);

/// Color used for Stroke/Grey.
const _strokeGrey = Color(0xFFBABDC1);

/// Color used for Selected/Items.
const _selectedItems = Color(0xFFFF6347);

/// Color used for Ai/Grey.
const _aiGrey = Color(0xFF686868);

/// Color used for Suggestion/Grey.
const _suggestionGrey = Color(0xFFA0A0A5);

/// Color used for Success/Online.
const _successOnline = Color(0xFF0CF13E);

/// Color used for GreenColor.
const _greenColor = Color(0xFFC3E8D8);

/// Color used for GreenColor2.
const _greenColor2 = Color(0xFF06AB79);

/// Color used for BranchCategoryColor.
const _branchCategoryColor = Color(0xFFFFFDE4);

/// Neutral/neutral-400
const _neutralColor = Color(0xFF4C555F);

/// Secondary Gradient Color
const _secondaryGradientColor = Color(0xFFF1F1F1);

/// Secondary/secondary-900
const _secondarySecondary900 = Color(0xFF6B5400);

final _textTheme = base.textTheme.apply(
  fontFamily: UiConstants.mainFontFamily,
  displayColor: _onSurfaceColor,
  bodyColor: _onSurfaceColor,
);

final _primaryTextTheme = base.primaryTextTheme.apply(
  fontFamily: UiConstants.mainFontFamily,
);

final lightTheme = base.copyWith(
  brightness: Brightness.light,
  colorScheme: const ColorScheme.light(
    primary: _primaryColor,
    onPrimary: _onPrimaryColor,
    secondary: _secondaryColor,
    error: _errorColor,
    surface: _surfaceColor,
    onSurface: _onSurfaceColor,
    secondaryFixed: _fontsSecondary,
    secondaryContainer: _fontsGrey,
    tertiary: _hintColor,
    tertiaryContainer: _strokeColor,
    tertiaryFixed: _strokeGrey,
    tertiaryFixedDim: _fontsGrey2,
    onTertiary: _fontsGrey3,
    primaryContainer: _selectedItems,
    primaryFixed: _aiGrey,
    inversePrimary: _suggestionGrey,
    inverseSurface: _successOnline,
    onTertiaryFixed: _greenColor,
    primaryFixedDim: _branchCategoryColor,
    outline: _iconGrey,
    outlineVariant: _greenColor2,
    scrim: _neutralColor,
    surfaceDim: _secondaryGradientColor,
    secondaryFixedDim: _secondarySecondary900,
  ),
  primaryColor: _primaryColor,
  cardColor: _cardColor,
  scaffoldBackgroundColor: _surfaceColor,
  hintColor: _hintColor,
  dividerColor: _dividerColor,
  textTheme: _textTheme,
  primaryTextTheme: _primaryTextTheme,
  shadowColor: _shadowColor,
  disabledColor: _disableColor,
  appBarTheme: AppBarTheme(
    centerTitle: true,
    scrolledUnderElevation: 0,
    backgroundColor: _surfaceColor,
    surfaceTintColor: _surfaceColor,
    titleTextStyle: _textTheme.titleLarge?.copyWith(
      fontSize: FontSize.s22,
      fontWeight: FontWeight.w700,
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
    fillColor: _filedColor,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UiConstants.dimensionBorderRadius),
      borderSide: const BorderSide(color: _strokeColor),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UiConstants.dimensionBorderRadius),
      borderSide: const BorderSide(color: _strokeColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UiConstants.dimensionBorderRadius),
      borderSide: const BorderSide(color: _strokeColor),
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
      fontSize: FontSize.s16,
      fontWeight: FontWeight.w400,
      color: _hintColor.withAlpha(75),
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
      foregroundColor: _secondaryColor,
      elevation: 0,
      fixedSize: const Size.fromWidth(345),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      textStyle: _textTheme.labelLarge?.copyWith(
        fontSize: FontSize.s18,
        fontWeight: FontWeight.w700,
      ),
      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 32),
      disabledBackgroundColor: _primaryColor.withAlpha(110),
      disabledForegroundColor: _disableColor,
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: _onSurfaceColor,
      elevation: 0,
      fixedSize: const Size.fromWidth(345),
      side: const BorderSide(color: _secondaryColor),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      textStyle: _textTheme.labelLarge?.copyWith(
        fontSize: FontSize.s18,
        fontWeight: FontWeight.w700,
      ),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 32),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: _hintColor.withAlpha(102),
      textStyle: _textTheme.labelLarge?.copyWith(
        fontSize: FontSize.s18,
        fontWeight: FontWeight.w400,
      ),
    ),
  ),
  dividerTheme: const DividerThemeData(color: _dividerColor, thickness: 1),
  tabBarTheme: TabBarThemeData(
    dividerColor: _dividerColor,
    labelColor: _onSurfaceColor,
    unselectedLabelColor: _onSurfaceColor,
    labelStyle: _textTheme.titleSmall?.copyWith(
      fontSize: FontSize.s18,
      fontWeight: FontWeight.w700,
    ),
    unselectedLabelStyle: _textTheme.titleSmall?.copyWith(
      fontSize: FontSize.s18,
      fontWeight: FontWeight.w700,
    ),
    indicatorSize: TabBarIndicatorSize.tab,
  ),
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith<Color>((state) {
      if (state.contains(WidgetState.selected)) {
        return _primaryColor;
      }
      return _primaryColor;
    }),
    trackColor: WidgetStateProperty.resolveWith<Color>((state) {
      if (state.contains(WidgetState.selected)) {
        return _primaryColor;
      }
      return Colors.transparent;
    }),
    trackOutlineColor: WidgetStateProperty.resolveWith<Color>((state) {
      if (state.contains(WidgetState.selected)) {
        return _primaryColor;
      }
      return _primaryColor;
    }),
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: _cardColor,
    surfaceTintColor: _cardColor,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    insetPadding: const EdgeInsets.all(24),
    constraints: const BoxConstraints(maxWidth: 345, minWidth: 345),
  ),
  scrollbarTheme: const ScrollbarThemeData(
    thumbColor: WidgetStatePropertyAll(_dividerColor),
    interactive: true,
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Colors.transparent,
  ),
  bottomSheetTheme: const BottomSheetThemeData(
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    constraints: BoxConstraints(minWidth: 500, maxWidth: 500),
  ),
  iconButtonTheme: const IconButtonThemeData(
    style: ButtonStyle(
      foregroundColor: WidgetStatePropertyAll(_iconGrey),
      iconSize: WidgetStatePropertyAll(22),
    ),
  ),
  chipTheme: ChipThemeData(
    color: WidgetStateProperty.resolveWith<Color>((state) {
      if (state.contains(WidgetState.selected)) {
        return _primaryColor;
      }
      return Colors.transparent;
    }),
    elevation: 0,
    checkmarkColor: _secondaryColor,
    labelStyle: _textTheme.titleSmall?.copyWith(
      fontSize: FontSize.s14,
      fontWeight: FontWeight.w400,
    ),
    secondaryLabelStyle: _textTheme.titleSmall?.copyWith(
      fontSize: FontSize.s16,
      fontWeight: FontWeight.w400,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: .circular(8),
      side: BorderSide.none,
    ),
    side: BorderSide.none,
    padding: const .symmetric(horizontal: 12, vertical: 8),
    labelPadding: const .all(0),
  ),
  checkboxTheme: CheckboxThemeData(
    fillColor: WidgetStateProperty.resolveWith<Color>((state) {
      if (state.contains(WidgetState.selected)) {
        return _selectedItems;
      }
      return Colors.transparent;
    }),
    side: const BorderSide(color: _strokeGrey),
    shape: RoundedRectangleBorder(borderRadius: .circular(4)),
  ),
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: _secondaryColor,
    selectionColor: _primaryColor,
    selectionHandleColor: _secondaryColor,
  ),
);

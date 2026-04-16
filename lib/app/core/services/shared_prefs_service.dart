import 'dart:convert';

import 'package:dajajati/features/auth/domain/entities/user_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A service class that wraps [SharedPreferences] functionality
/// for managing language preference persistently.
class SharedPrefsService {
  /// Key used to store the selected language code.
  static const _keyLang = 'lang';

  /// Key used to store the selected theme.
  static const _keyTheme = 'theme';

  /// Key used to store skip on boarding.
  static const _keySkip = 'skip_welcome';
  static const _keySkipBoarding = 'skip_boarding';
  static const _keyUser = 'user';
  static const _keySearch = 'search';

  /// Instance of SharedPreferences injected via constructor.
  final SharedPreferences _prefs;

  /// Constructor that takes an initialized [SharedPreferences] instance.
  SharedPrefsService(this._prefs);

  /// Retrieves the currently saved language code from SharedPreferences.
  /// Returns `null` if no language has been saved yet.
  String? getCurrentLanguage() {
    return _prefs.getString(_keyLang);
  }

  /// Saves the selected language code to SharedPreferences.
  /// Returns a [Future] that completes when the value is stored.
  Future<void> setCurrentLanguage(String language) {
    return _prefs.setString(_keyLang, language);
  }

  /// Retrieves the currently saved theme from SharedPreferences.
  /// Returns `null` if no theme has been saved yet.
  String? getCurrentTheme() {
    return _prefs.getString(_keyTheme);
  }

  /// Saves the selected theme to SharedPreferences.
  /// Returns a [Future] that completes when the value is stored.
  Future<void> setCurrentTheme(String theme) {
    return _prefs.setString(_keyTheme, theme);
  }

  bool? getCurrentSkipValue() {
    return _prefs.getBool(_keySkip);
  }

  Future<void> setCurrentSkipValue(bool value) {
    return _prefs.setBool(_keySkip, value);
  }

  bool? getCurrentSkipBoardingValue() {
    return _prefs.getBool(_keySkipBoarding);
  }

  Future<void> setCurrentSkipBoardingValue(bool value) {
    return _prefs.setBool(_keySkipBoarding, value);
  }

  UserEntity? getUserFromLocal() {
    if (_prefs.getString(_keyUser) != null) {
      return UserEntity.fromJson(jsonDecode(_prefs.getString(_keyUser)!));
    }
    return null;
  }

  Future<void> setUserToLocal(UserEntity user) {
    return _prefs.setString(_keyUser, jsonEncode(user.toJson()));
  }

  Future<void> deleteUserFromLocal() {
    return _prefs.remove(_keyUser);
  }

  Future<void> saveStringList(String item) async {
    final items = getStringList();
    items.add(item);
    await _prefs.setStringList(_keySearch, items);
  }

  List<String> getStringList() {
    return _prefs.getStringList(_keySearch) ?? [];
  }

  Future<void> clearStringList() async {
    await _prefs.remove(_keySearch);
  }
}

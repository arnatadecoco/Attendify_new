import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../config/translations/localization_service.dart';

class MySharedPref {
  MySharedPref._();

  static late SharedPreferences _sharedPreferences;

  static const String _currentLocalKey = 'current_local';
  static const String _lightThemeKey = 'is_theme_light';
  static const String _pageSizeKey = 'page_size';
  static const String _firstOpenKey = 'first_open';

  // TAMBAHAN UNTUK LOGIN DOSEN
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _lecturerNameKey = 'lecturer_name';
  static const String _lecturerNipKey = 'lecturer_nip';

  static Future<void> init() async {
    _sharedPreferences = await SharedPreferences.getInstance();
  }

  static setStorage(SharedPreferences sharedPreferences) {
    _sharedPreferences = sharedPreferences;
  }

  static Future<void> setPageSize(int pageSize) =>
      _sharedPreferences.setInt(_pageSizeKey, pageSize);

  static int getPageSize() =>
      _sharedPreferences.getInt(_pageSizeKey) ?? 20;

  static Future<void> setIsFirstOpen(bool firstOpen) =>
      _sharedPreferences.setBool(_firstOpenKey, firstOpen);

  static bool getIsFirstOpen() =>
      _sharedPreferences.getBool(_firstOpenKey) ?? true;

  static Future<void> setThemeIsLight(bool lightTheme) =>
      _sharedPreferences.setBool(_lightThemeKey, lightTheme);

  static bool getThemeIsLight() =>
      _sharedPreferences.getBool(_lightThemeKey) ?? true;

  static Future<void> setCurrentLanguage(String languageCode) =>
      _sharedPreferences.setString(
        _currentLocalKey,
        languageCode,
      );

  static Locale getCurrentLocal() {
    String? langCode =
        _sharedPreferences.getString(_currentLocalKey);

    if (langCode == null) {
      return LocalizationService.defaultLanguage;
    }

    return LocalizationService
        .supportedLanguages[langCode]!;
  }

  // ==========================
  // SESSION LOGIN DOSEN
  // ==========================

  static Future<void> setIsLoggedIn(bool value) =>
      _sharedPreferences.setBool(
        _isLoggedInKey,
        value,
      );

  static bool getIsLoggedIn() =>
      _sharedPreferences.getBool(
        _isLoggedInKey,
      ) ??
      false;

  static Future<void> setLecturerName(String name) =>
      _sharedPreferences.setString(
        _lecturerNameKey,
        name,
      );

  static String getLecturerName() =>
      _sharedPreferences.getString(
        _lecturerNameKey,
      ) ??
      '';

  static Future<void> setLecturerNip(String nip) =>
      _sharedPreferences.setString(
        _lecturerNipKey,
        nip,
      );

  static String getLecturerNip() =>
      _sharedPreferences.getString(
        _lecturerNipKey,
      ) ??
      '';

  static Future<void> clear() async =>
      await _sharedPreferences.clear();
}
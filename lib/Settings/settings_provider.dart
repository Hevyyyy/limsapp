import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  String _languageCode = 'en';

  bool get isDarkMode => _isDarkMode;
  String get languageCode => _languageCode;

  Locale get currentLocale => Locale(_languageCode); // ✅ Use this in MaterialApp

  void toggleTheme(bool isDark) {
    _isDarkMode = isDark;
    notifyListeners();
  }

  void setLanguage(String langCode) {
    if (_languageCode != langCode) {
      _languageCode = langCode;
      notifyListeners(); // ✅ Forces MaterialApp to rebuild with new locale
    }
  }
}

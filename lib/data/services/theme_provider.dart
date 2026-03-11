import 'package:flutter/material.dart';
import '../../core/utils/shared_prefs.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;

  ThemeProvider() {
    _loadTheme();
  }

  void _loadTheme() {
    final themeString = SharedPrefs.getThemeMode();
    _themeMode = themeString == 'dark' ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    if (_themeMode == ThemeMode.light) {
      _themeMode = ThemeMode.dark;
      await SharedPrefs.saveThemeMode('dark');
    } else {
      _themeMode = ThemeMode.light;
      await SharedPrefs.saveThemeMode('light');
    }
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await SharedPrefs.saveThemeMode(mode == ThemeMode.dark ? 'dark' : 'light');
    notifyListeners();
  }

  bool get isDarkMode => _themeMode == ThemeMode.dark;
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/utils/shared_prefs.dart';

final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeState>((ref) {
  return ThemeNotifier();
});

class ThemeState {
  final ThemeMode themeMode;

  ThemeState({this.themeMode = ThemeMode.light});

  ThemeState copyWith({ThemeMode? themeMode}) {
    return ThemeState(
      themeMode: themeMode ?? this.themeMode,
    );
  }

  bool get isDarkMode => themeMode == ThemeMode.dark;
}

class ThemeNotifier extends StateNotifier<ThemeState> {
  ThemeNotifier() : super(ThemeState()) {
    _loadTheme();
  }

  void _loadTheme() {
    final themeString = SharedPrefs.getThemeMode();
    final themeMode = themeString == 'dark' ? ThemeMode.dark : ThemeMode.light;
    state = state.copyWith(themeMode: themeMode);
  }

  Future<void> toggleTheme() async {
    if (state.themeMode == ThemeMode.light) {
      state = state.copyWith(themeMode: ThemeMode.dark);
      await SharedPrefs.saveThemeMode('dark');
    } else {
      state = state.copyWith(themeMode: ThemeMode.light);
      await SharedPrefs.saveThemeMode('light');
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await SharedPrefs.saveThemeMode(mode == ThemeMode.dark ? 'dark' : 'light');
  }
}

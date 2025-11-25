import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _themeModeStorageKey = 'themeMode';

class ThemeModeNotifier extends ChangeNotifier {
  // This is a placeholder for the actual implementation of ThemeModeNotifier.
  // In a real application, this class would manage the theme mode state
  // (e.g., light, dark, system) and notify listeners of changes.
  ThemeMode _mode = ThemeMode.system;

  ThemeMode get mode => _mode;

  ThemeModeNotifier() {
    _loadFromStorage();
  }

  Future<void> _loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedMode = prefs.getString(_themeModeStorageKey);

    switch (savedMode) {
      case 'light':
        _mode = ThemeMode.light;
        break;
      case 'dark':
        _mode = ThemeMode.dark;
        break;
      case 'system':
      default:
        _mode = ThemeMode.system;
    }

    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _mode = mode;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    String modeString;
    switch (mode) {
      case ThemeMode.light:
        modeString = 'light';
        break;
      case ThemeMode.dark:
        modeString = 'dark';
        break;
      case ThemeMode.system:
        modeString = 'system';
    }

    await prefs.setString(_themeModeStorageKey, modeString);
  }

  Future<void> toggleTheme() async {
    if (_mode == ThemeMode.dark) {
      await setThemeMode(ThemeMode.light);
    } else {
      await setThemeMode(ThemeMode.dark);
    }
  }
}

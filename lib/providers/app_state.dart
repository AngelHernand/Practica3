import 'package:flutter/material.dart';

enum ThemeColor { guinda, azul }

class AppState extends ChangeNotifier {
  bool _isDarkMode = false;
  ThemeColor _currentThemeColor = ThemeColor.guinda;

  bool get isDarkMode => _isDarkMode;
  ThemeColor get currentThemeColor => _currentThemeColor;

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setThemeColor(ThemeColor color) {
    _currentThemeColor = color;
    notifyListeners();
  }

  void setDarkMode(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }
}
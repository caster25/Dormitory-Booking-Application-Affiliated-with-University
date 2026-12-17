import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  // เริ่มต้นให้ใช้ Light Mode
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}

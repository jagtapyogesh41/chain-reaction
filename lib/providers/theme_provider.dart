import 'package:flutter/material.dart';

enum AppTheme { light, dark, ocean }

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  AppTheme _appTheme = AppTheme.light;

  ThemeMode get themeMode => _themeMode;
  AppTheme get appTheme => _appTheme;

  void toggleTheme() {
    _appTheme = _appTheme == AppTheme.light ? AppTheme.dark : AppTheme.light;
    _themeMode = _appTheme == AppTheme.dark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setSystemTheme() {
    _themeMode = ThemeMode.system;
    _appTheme = AppTheme.light;
    notifyListeners();
  }

  void setOceanTheme() {
    _appTheme = AppTheme.ocean;
    _themeMode = ThemeMode.light;
    notifyListeners();
  }
}

import 'package:flutter/material.dart';
import '../models/theme_model.dart';

class ThemeViewModel extends ChangeNotifier {
  AppTheme _theme = AppTheme.Light;

  AppTheme get theme => _theme;

  ThemeMode get themeMode =>
      _theme == AppTheme.Light ? ThemeMode.light : ThemeMode.dark;

  void toggleTheme() {
    _theme = _theme == AppTheme.Light ? AppTheme.Dark : AppTheme.Light;
    notifyListeners();
  }
}

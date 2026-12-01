import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  bool isLightTheme = false;
  bool isAmoled = false;
  Locale currentLocale = const Locale('ru');

  void toggleTheme() { isLightTheme = !isLightTheme; if(isLightTheme) isAmoled = false; notifyListeners(); }
  void toggleAmoled() { isAmoled = !isAmoled; if(isAmoled) isLightTheme = false; notifyListeners(); }
  void setLocale(Locale locale) { currentLocale = locale; notifyListeners(); }
}
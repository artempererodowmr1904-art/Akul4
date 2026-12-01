import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) => Localizations.of<AppLocalizations>(context, AppLocalizations);
  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_name': 'AKUL4', 'select_mode': 'Select Work Mode',
      'mode_normal': 'Normal User', 'mode_shizuku': 'Shizuku (ADB)', 'mode_root': 'Root (Superuser)',
      'home': 'Home', 'profile': 'Profile', 'settings': 'Settings',
      'bt': 'Bluetooth', 'wifi': 'Wi-Fi', 'ir': 'IR Remote', 'nfc': 'NFC', 'other': 'Other',
      'theme': 'Dark Theme', 'amoled': 'AMOLED Theme', 'lang': 'Language',
    },
    'ru': {
      'app_name': 'AKUL4', 'select_mode': 'Выбери режим работы',
      'mode_normal': 'Обычный пользователь', 'mode_shizuku': 'Shizuku (ADB)', 'mode_root': 'Root (Superuser)',
      'home': 'Главная', 'profile': 'Профиль', 'settings': 'Настройки',
      'bt': 'Bluetooth', 'wifi': 'Wi-Fi', 'ir': 'ИК-пульт', 'nfc': 'NFC', 'other': 'Другое',
      'theme': 'Темная тема', 'amoled': 'AMOLED тема', 'lang': 'Язык',
    },
  };

  String t(String key) => _localizedValues[locale.languageCode]?[key] ?? key;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();
  @override
  bool isSupported(Locale locale) => ['en', 'ru'].contains(locale.languageCode);
  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);
  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

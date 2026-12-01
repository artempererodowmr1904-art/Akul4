import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'core/theme.dart';
import 'core/localization.dart';
import 'providers/mode_provider.dart';
import 'providers/log_provider.dart';
import 'providers/settings_provider.dart';
import 'screens/auth/mode_select_screen.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => ModeProvider()),
      ChangeNotifierProvider(create: (_) => LogProvider()),
      ChangeNotifierProvider(create: (_) => SettingsProvider()),
    ],
    child: const Akul4App(),
  ));
}

class Akul4App extends StatelessWidget {
  const Akul4App({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context);
    return MaterialApp(
      title: 'AKUL4',
      debugShowCheckedModeBanner: false,
      theme: Akul4Theme.getTheme(isLight: settings.isLightTheme, isAmoled: settings.isAmoled),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('ru')],
      locale: settings.currentLocale,
      home: const ModeSelectScreen(),
    );
  }
}

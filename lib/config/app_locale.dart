import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppLocale {
  AppLocale._();

  // Langue par défaut
  static const Locale localePardefaut = Locale('fr', 'FR');

  // Langues supportées
  static const List<Locale> toutesLesLocales = [
    Locale('fr', 'FR'),
    Locale('en', 'US'),
    Locale('ar', 'SA'),
  ];

  // Delegates
  static const List<LocalizationsDelegate<dynamic>> delegates = [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  // Callback EXACT demandé par MaterialApp
  static Locale localeListResolutionCallback(
    List<Locale>? locales,
    Iterable<Locale> supportedLocales,
  ) {
    if (locales != null && locales.isNotEmpty) {
      for (var locale in locales) {
        for (var supportedLocale in supportedLocales) {
          if (locale.languageCode == supportedLocale.languageCode) {
            return supportedLocale;
          }
        }
      }
    }
    return localePardefaut;
  }
}
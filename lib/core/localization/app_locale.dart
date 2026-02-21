import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppLocale {
  AppLocale._();
  //langue par defaut
  static Locale localePardefaut = Locale('fr', 'Fr');

  //Les langues supportées
  List<Locale> toutesLesLocales = [
    Locale('fr', 'Fr'),
    Locale('en', 'US'),
    Locale('ar', 'SA'),
  ];

  //les delegates de lacalisation
  static List<LocalizationsDelegate<dynamic>> delegates = [
    //AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  //Resolution de la locale par defaut
  static Locale resolutionLocale(
    Locale? locale,
    Iterable<Locale> supportedLocales,
  ) {
    if (locale != null) {
      for (Locale supportedLocale in supportedLocales) {
        if (supportedLocale.languageCode == locale.languageCode &&
            supportedLocale.countryCode == locale.countryCode) {
          return supportedLocale;
        }
      }
    }
    return localePardefaut;
  }
}

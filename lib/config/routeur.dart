import 'package:app3_dbe6_isep/view/page_acceuil.dart';
import 'package:app3_dbe6_isep/view/page_boutique.dart';
import 'package:app3_dbe6_isep/view/page_compteur.dart';
import 'package:app3_dbe6_isep/view/page_profil.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  // definir les routes de l'application
  static const String routeAcceuil = '/page-acceuil';
  static const String pageCompteur = '/page-compteur';
  static const String pageBoutique = '/page-boutique';
  static const String pageProfil = '/page-profil';

  //definir la map des routes
  static final Map<String, WidgetBuilder> toutesLesRoutes = {
    routeAcceuil: (context) => PageAcceuil(),
    pageCompteur: (context) => PageCompteur(),
    pageBoutique: (context) => PageBoutique(),
    pageProfil: (context) => PageProfil(),
  };

  //Route par defaut
  static Route<dynamic> routePardefaut(RouteSettings settings){
    return MaterialPageRoute(builder: (context)=> PageAcceuil());
  }
}

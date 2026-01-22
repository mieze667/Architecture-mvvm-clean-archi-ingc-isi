import 'package:app_mvvm_ingc_isi/app_state.dart';
import 'package:app_mvvm_ingc_isi/utils/routeur.dart';
import 'package:app_mvvm_ingc_isi/utils/theme_perso.dart';
import 'package:app_mvvm_ingc_isi/views/page_accueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main(){
  AppState appState = AppState();
  runApp(ChangeNotifierProvider(
    //create: (context) => AppState(),
    create: (context)=> appState,
    child: MonApplication()));
}


class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build (BuildContext context) {
    print("Construction de l'application");
    context.watch<AppState>(); //S'abonne mon application a AppState
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routeur.routeInitiale,
      routes: Routeur.routes,
      onUnknownRoute: (settings) => MaterialPageRoute(builder: (context)=> PageAccueil()),

      locale: Locale('fr','FR'),
      supportedLocales: [
        Locale('fr','FR'),
        Locale('en','US'),

      ],
      localizationsDelegates: [
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      theme: ThemePerso.modeclair,
      darkTheme: ThemePerso.modesombre,

      //la selection du thème
      themeMode: AppState().themechoisi ??  ThemeMode.system,
    );
  }
}
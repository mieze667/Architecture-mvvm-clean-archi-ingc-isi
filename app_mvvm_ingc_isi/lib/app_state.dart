import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppState extends ChangeNotifier {
  static final AppState _singleton = AppState._internal();

  AppState._internal();
  factory AppState() =>_singleton;
  ThemeMode? themechoisi;
  bool estConnect = false;

  // Notifier tous les widgets abonnés a notre instance
  void update(VoidCallback callback){
    callback();
    notifyListeners(); // permet de rebuilder toutes les pages abonnees
  }
}
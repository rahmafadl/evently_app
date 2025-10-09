import 'package:flutter/cupertino.dart';

class AppLocaleProvider extends ChangeNotifier {
  String appLanguage = 'en' ;

  void changLanguage (String newLanguage) {
    if (appLanguage == newLanguage){
      return;
  }
    appLanguage == newLanguage ;
    notifyListeners();
  }
}
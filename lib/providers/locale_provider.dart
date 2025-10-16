import 'package:flutter/material.dart';

class AppLocaleProvider extends ChangeNotifier {
  String appLanguage = 'ar';

  void changeLanguage(String newLanguage) {
    if (appLanguage == newLanguage) {
      return;
    }
    appLanguage = newLanguage;
    notifyListeners();
  }
}
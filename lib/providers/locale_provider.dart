import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

class AppLocaleProvider extends ChangeNotifier {
  String appLanguage = 'ar' ;

  void changLanguage(BuildContext context, String newLanguage) async {
    if (appLanguage == newLanguage){
      return;
    }
    appLanguage = newLanguage;
    await context.setLocale(Locale(appLanguage));
    notifyListeners();
  }
}
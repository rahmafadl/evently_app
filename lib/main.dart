import 'package:easy_localization/easy_localization.dart';
import 'package:evently_app/providers/locale_provider.dart';
import 'package:evently_app/screens/home_screen/home_screen.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:evently_app/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import 'l10n/app_localizations.dart';
  void main() async{
    WidgetsFlutterBinding.ensureInitialized();
    await EasyLocalization.ensureInitialized();
    runApp(
     EasyLocalization(
          supportedLocales: [
            Locale('en'),Locale('ar'),
          ],
          path: 'assets/translations',
          fallbackLocale: Locale('en'),
          // startLocale: Locale('ar'),
          child: ChangeNotifierProvider(
            create : (context) => AppLocaleProvider(),
              child: MyApp()),
        ),
    );
  }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLocaleProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.homeRouteName,
      routes: {
        AppRoutes.homeRouteName : (context) => HomeScreen(),
      },
      theme: AppTheme.lightMode,
      darkTheme: AppTheme.darkMode,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: Locale(languageProvider.appLanguage),

      // locale: Locale('en'),
      // localizationsDelegates: AppLocalizations.localizationsDelegates,
      // supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}

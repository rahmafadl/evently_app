import 'package:evently_app/providers/locale_provider.dart';
import 'package:evently_app/screens/home_screen/home_screen.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:evently_app/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
        create: (context) => AppLocaleProvider(),
        child: MyApp()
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
       routes: {
        AppRoutes.homeRouteName : (_)=> HomeScreen()
       },
      initialRoute: AppRoutes.homeRouteName,
      theme: AppTheme.lightMode,
      darkTheme: AppTheme.darkMode,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        Locale('en'),
        Locale('ar'),
      ],
      locale: Locale(languageProvider.appLanguage),
    );
  }
}
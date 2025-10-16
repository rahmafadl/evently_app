import 'package:evently_app/providers/locale_provider.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../l10n/app_localizations.dart';

class ProfileTap extends StatelessWidget {
  const ProfileTap({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLocaleProvider>(context);
    var localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
          backgroundColor: AppColors.primaryColor,
          title: Text(localizations.language)
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.language,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),

             InkWell(
              onTap: () {
                languageProvider.changeLanguage('en');
              },
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: languageProvider.appLanguage == 'en'
                      ? AppColors.primaryColor.withOpacity(0.1)
                      : Colors.transparent,
                  border: Border.all(
                    color: languageProvider.appLanguage == 'en'
                        ? AppColors.primaryColor
                        : Colors.grey,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      languageProvider.appLanguage == 'en'
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      color: languageProvider.appLanguage == 'en'
                          ? AppColors.primaryColor
                          : Colors.grey,
                    ),
                    SizedBox(width: 16),
                    Text(
                      'English',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: languageProvider.appLanguage == 'en'
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 12),

             InkWell(
              onTap: () {
                languageProvider.changeLanguage('ar');
              },
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: languageProvider.appLanguage == 'ar'
                      ? AppColors.primaryColor.withOpacity(0.1)
                      : Colors.transparent,
                  border: Border.all(
                    color: languageProvider.appLanguage == 'ar'
                        ? AppColors.primaryColor
                        : Colors.grey,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      languageProvider.appLanguage == 'ar'
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      color: languageProvider.appLanguage == 'ar'
                          ? AppColors.primaryColor
                          : Colors.grey,
                    ),
                    SizedBox(width: 16),
                    Text(
                      'العربية',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: languageProvider.appLanguage == 'ar'
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
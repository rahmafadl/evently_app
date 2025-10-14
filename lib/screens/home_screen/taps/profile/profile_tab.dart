import 'package:easy_localization/easy_localization.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:flutter/material.dart';

class ProfileTap extends StatelessWidget {
  const ProfileTap({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: Text('language'.tr())
      ),
    );
  }
}

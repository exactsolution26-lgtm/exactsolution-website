import 'package:flutter/material.dart';

import '../core/constants/app_strings.dart';
import '../core/theme/app_theme.dart';
import '../features/home/presentation/home_page.dart';

class PersonalKhataBookApp extends StatelessWidget {
  const PersonalKhataBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      theme: AppTheme.light(),
      home: const HomePage(),
    );
  }
}


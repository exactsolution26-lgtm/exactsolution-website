import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:khata_book/core/theme/app_theme.dart';
import 'package:khata_book/features/khata/presentation/khata_home_page.dart';

class KhataBookApp extends StatelessWidget {
  const KhataBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khata Book',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
      ),
      home: const KhataHomePage(),
    );
  }
}

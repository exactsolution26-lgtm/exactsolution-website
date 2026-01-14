import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appName),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Offline personal khata book.\n'
            'Next: create parties, entries, and SQLite tables.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}


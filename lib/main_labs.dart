import 'package:flutter/material.dart';

import 'screens/labs_home.dart';
import 'theme/app_theme.dart';

// `flutter run -t lib/main_labs.dart`
void main() {
  runApp(const LabsApp());
}

class LabsApp extends StatelessWidget {
  const LabsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const LabsHome(),
    );
  }
}

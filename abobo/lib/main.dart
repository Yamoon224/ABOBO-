import 'package:flutter/material.dart';
import 'package:abobo/mobile_app/app_theme.dart';

import 'package:abobo/mobile_app/screens/main.dart';
import 'package:abobo/mobile_app/screens/splash.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  // Vérifier si c’est le premier lancement
  // final prefs = await SharedPreferences.getInstance();
  // final isFirstLaunch = prefs.getBool('isFirstLaunch') ?? true;

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  //final bool isFirstLaunch;

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Abobo+',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const Main(),
    );
  }
}
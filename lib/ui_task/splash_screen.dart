
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'onboarding1.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String logoPath = 'assets/images/unschool_logo.svg.svg';
  Color backgroundColor = const Color(0xFF004097);
  int durationSeconds = 3;

  @override
  void initState() {
    super.initState();
    loadSplashData();
  }

  Future<void> loadSplashData() async {
    try {
      final String jsonString =
      await rootBundle.loadString('lib/data/ui_data.json');

      final Map<String, dynamic> jsonData = jsonDecode(jsonString);

      final Map<String, dynamic> splashData = jsonData['splash'];

      if (!mounted) return;

      setState(() {
        logoPath = splashData['logo'] ?? logoPath;

        final String colorValue =
            splashData['backgroundColor'] ?? '#004097';

        backgroundColor = Color(
          int.parse(colorValue.replaceFirst('#', '0xFF')),
        );

        durationSeconds = splashData['durationSeconds'] ?? 3;
      });
    } catch (e) {
      debugPrint('Splash JSON loading error: $e');
    }

    await Future.delayed(Duration(seconds: durationSeconds));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const Onboarding1Screen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: SvgPicture.asset(
          logoPath,
          width: 276.68,
          height: 65.04,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

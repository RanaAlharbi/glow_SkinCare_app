import 'dart:async';
import 'package:flutter/material.dart';
import 'package:glow_app/app_colors.dart';
import 'package:glow_app/feature_glow_insights/screen/glow_insights_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // after 3 seconds go to Glow Insights Screen
    Timer(
      const Duration(seconds: 3),
      () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const GlowInsightsScreen()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary, // splash background color
      body: Center(
        child: Image.asset(
          "assets/images/logo.png",
          height: 200, // size of brand logo
        ),
      ),
    );
  }
}

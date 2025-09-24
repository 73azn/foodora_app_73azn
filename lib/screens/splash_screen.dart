import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foodora_app_73azn/screens/auth_screen.dart';
import 'package:foodora_app_73azn/theme.dart';


//splash screen for the loading screen

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<StatefulWidget> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(
      Duration(seconds: 3),
      () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => AuthScreen()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentGeometry.topLeft,
              end: AlignmentGeometry.bottomRight,
              colors: AppTheme.gradient,
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: 0,
          child: Image(image: AssetImage("assets/img/logo.png")),
        ),
        Positioned(
          bottom: 35,
          right: -100,
          child: Image.asset("assets/img/vig.png", width: 392),
        ),
      ],
    ),
  );
}

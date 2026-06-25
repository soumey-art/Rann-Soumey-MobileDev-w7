import 'package:flutter/material.dart';

import 'screen/bye_bye_screen.dart';
import 'screen/temperature_screen.dart';
import 'screen/welcome_screen.dart';

class TemperatureApp extends StatefulWidget {
  const TemperatureApp({super.key});

  @override
  State<TemperatureApp> createState() => _TemperatureAppState();
}

class _TemperatureAppState extends State<TemperatureApp> {
  int currentScreen = 0;

  void restart() {
    setState(() {
      currentScreen = 0;
    });
  }

  void goToTemperature() {
    setState(() {
      currentScreen = 1;
    });
  }

  void goToByeBye() {
    setState(() {
      currentScreen = 2;
    });
  }

  @override
  Widget build(context) {
    Widget activeScreen;

    if (currentScreen == 0) {
      activeScreen = WelcomeScreen(onStart: goToTemperature);
    } else if (currentScreen == 1) {
      activeScreen = TemperatureScreen(onFinish: goToByeBye);
    } else {
      activeScreen = ByeByeScreen(onRestart: restart);
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff16C062), Color(0xff00BCDC)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: activeScreen,
        ),
      ),
    );
  }
}

void main() {
  runApp(const TemperatureApp());
}

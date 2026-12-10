import 'package:flutter/material.dart';

import '../core/mini_app/nest_controller.dart';
import '../core/theme/dark_theme.dart';
import '../core/theme/light_theme.dart';
import '../features/home/home_screen.dart';
import '../features/onboarding/welcome_screen.dart';
import 'routes.dart';

class SolnestApp extends StatelessWidget {
  const SolnestApp({super.key, required this.controller});

  final NestController controller;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Solnest',
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      home: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          if (!controller.onboarded) {
            return WelcomeScreen(controller: controller);
          }
          return HomeScreen(
            controller: controller,
            onOpenLibrary: () => openLibrary(context, controller),
            onOpenMiniApp: (app) => openMiniApp(context, app),
          );
        },
      ),
    );
  }
}

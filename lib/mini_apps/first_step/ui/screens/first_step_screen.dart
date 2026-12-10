import 'package:flutter/material.dart';

import '../../../../core/widgets/mini_app_placeholder.dart';

class FirstStepScreen extends StatelessWidget {
  const FirstStepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MiniAppPlaceholder(
      title: 'First Step',
      message: 'first_step0',
    );
  }
}

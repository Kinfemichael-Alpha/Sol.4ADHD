import 'package:material_ui/material_ui.dart';

import '../../mini_apps/move/ui/screens/just_start_screen.dart';

/// Full-screen "Just start" for any task, reusing the 2-minute ramp.
class JustStartPage extends StatelessWidget {
  const JustStartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Just start')),
      body: SafeArea(
        child: JustStartScreen(onBack: () => Navigator.of(context).pop()),
      ),
    );
  }
}

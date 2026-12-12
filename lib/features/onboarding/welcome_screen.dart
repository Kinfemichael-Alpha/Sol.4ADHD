import 'package:material_ui/material_ui.dart';

import '../../core/mini_app/nest_controller.dart';
import '../../core/theme/spacing.dart';
import '../../core/widgets/solnest_logo.dart';
import 'problem_option.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.controller});

  final NestController controller;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(Spacing.screen),
          children: [
            Row(
              children: [
                const SolnestLogo(),
                const SizedBox(width: Spacing.md),
                Text('Solnest', style: text.titleMedium),
              ],
            ),
            const SizedBox(height: 40),
            Text("What's hardest today?", style: text.headlineMedium),
            const SizedBox(height: Spacing.md),
            Text(
              "Pick one. We'll set up just that tool. You can add more later.",
              style: text.bodyLarge,
            ),
            const SizedBox(height: Spacing.xl),
            for (final app in controller.registry.all) ...[
              ProblemOption(
                app: app,
                onPick: () => controller.finishOnboarding(firstToolId: app.id),
              ),
              const SizedBox(height: Spacing.md),
            ],
            const SizedBox(height: Spacing.sm),
            Center(
              child: TextButton(
                onPressed: () => controller.finishOnboarding(),
                child: const Text('Skip for now'),
              ),
            ),
            Center(child: Text('No sign-up needed', style: text.bodyMedium)),
          ],
        ),
      ),
    );
  }
}

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/colors.dart';

class SunDial extends StatelessWidget {
  const SunDial({super.key, required this.fraction, this.size = 280});

  final double fraction;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Time left shown as a shrinking sun',
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _DialPainter(fraction)),
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  _DialPainter(this.fraction);

  final double fraction;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width * 124 / 280;
    canvas.drawCircle(center, radius, Paint()..color = SolnestColors.nightSurface);
    if (fraction > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        fraction.clamp(0, 1) * 2 * math.pi,
        true,
        Paint()..color = SolnestColors.sun,
      );
    }
    final tick = Paint()
      ..color = SolnestColors.nightMuted
      ..strokeWidth = 2;
    for (var i = 0; i < 12; i++) {
      final angle = i * math.pi / 6 - math.pi / 2;
      final dir = Offset(math.cos(angle), math.sin(angle));
      canvas.drawLine(center + dir * (radius + 6), center + dir * (radius + 14), tick);
    }
  }

  @override
  bool shouldRepaint(covariant _DialPainter oldDelegate) =>
      oldDelegate.fraction != fraction;
}

import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';

class SolnestLogo extends StatelessWidget {
  const SolnestLogo({super.key, this.size = 40});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Solnest',
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _LogoPainter()),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 96;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(24 * s),
      ),
      Paint()..color = SolnestColors.ink,
    );
    canvas.drawCircle(Offset(48 * s, 40 * s), 17 * s, Paint()..color = SolnestColors.sun);
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final outer = Path()
      ..moveTo(18 * s, 50 * s)
      ..cubicTo(24 * s, 76 * s, 72 * s, 76 * s, 78 * s, 50 * s);
    canvas.drawPath(outer, stroke..color = Colors.white..strokeWidth = 6 * s);
    final inner = Path()
      ..moveTo(29 * s, 73 * s)
      ..cubicTo(40 * s, 83 * s, 56 * s, 83 * s, 67 * s, 73 * s);
    canvas.drawPath(
      inner,
      stroke..color = const Color(0xFF8D9BE6)..strokeWidth = 5 * s,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme.dart';

/// The Aurelia mark, painted from the supplied logo geometry:
/// rounded orange tile, cream bean, cocoa crease, and a spark.
class AureliaMark extends StatelessWidget {
  const AureliaMark({super.key, this.size = 72});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _MarkPainter()),
    );
  }
}

class _MarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 512;
    canvas.save();
    canvas.scale(s);

    final tile = RRect.fromRectAndRadius(
      const Rect.fromLTWH(0, 0, 512, 512),
      const Radius.circular(116),
    );
    final base = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFFA24F), Color(0xFFB83A0A)],
      ).createShader(const Rect.fromLTWH(0, 0, 512, 512));
    canvas.drawRRect(tile, base);

    final glow = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.4, -0.6),
        radius: 0.95,
        colors: [Color(0x59FFFFFF), Color(0x00FFFFFF)],
      ).createShader(const Rect.fromLTWH(0, 0, 512, 512));
    canvas.drawRRect(tile, glow);

    final dash = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = const Color(0x4DFFF4E6);
    const radius = 196.0;
    const cx = 256.0;
    const cy = 256.0;
    const dashLen = 2.2;
    const gap = 12.0;
    final circ = 2 * math.pi * radius;
    var traveled = 0.0;
    while (traveled < circ) {
      final a0 = traveled / radius;
      final a1 = math.min(circ, traveled + dashLen) / radius;
      canvas.drawArc(
        Rect.fromCircle(center: const Offset(cx, cy), radius: radius),
        a0 - math.pi / 2,
        a1 - a0,
        false,
        dash,
      );
      traveled += dashLen + gap;
    }

    canvas.save();
    canvas.translate(256, 270);
    canvas.rotate(28 * math.pi / 180);
    canvas.translate(-256, -270);

    canvas.drawOval(
      Rect.fromCenter(center: const Offset(266, 284), width: 212, height: 292),
      Paint()..color = const Color(0x475A1400),
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(256, 270), width: 212, height: 292),
      Paint()..color = const Color(0xFFFFF4E6),
    );

    final crease = Path()
      ..moveTo(256, 130)
      ..cubicTo(302, 205, 210, 335, 256, 410);
    canvas.drawPath(
      crease,
      Paint()
        ..color = const Color(0xFFB83A0A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 20
        ..strokeCap = StrokeCap.round,
    );
    final highlight = Path()
      ..moveTo(178, 214)
      ..cubicTo(182, 184, 200, 160, 224, 148);
    canvas.drawPath(
      highlight,
      Paint()
        ..color = const Color(0xB3FFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round,
    );
    canvas.restore();

    final star = Path()
      ..moveTo(392, 108)
      ..lineTo(402, 140)
      ..lineTo(434, 150)
      ..lineTo(402, 160)
      ..lineTo(392, 192)
      ..lineTo(382, 160)
      ..lineTo(350, 150)
      ..lineTo(382, 140)
      ..close();
    canvas.drawPath(star, Paint()..color = const Color(0xFFFFD9A0));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class AureliaLockup extends StatelessWidget {
  const AureliaLockup({
    super.key,
    this.mark = 64,
    this.nameColor = const Color(0xFF2B1408),
    this.subColor = const Color(0xFFE36A1C),
    this.compact = false,
  });

  final double mark;
  final Color nameColor;
  final Color subColor;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AureliaMark(size: mark),
        SizedBox(width: compact ? 10 : 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Aurelia',
              style:
                  AureliaType.display(nameColor, compact ? 28 : 36, height: 1),
            ),
            const SizedBox(height: 2),
            Text(
              'COFFEE',
              style: AureliaType.sans(
                subColor,
                compact ? 10 : 12,
                weight: FontWeight.w700,
                letterSpacing: 2.4,
                height: 1,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// One of the three brand plates from the logo sheet.
class ThemePlate extends StatelessWidget {
  const ThemePlate({
    super.key,
    required this.colors,
    required this.selected,
    required this.onTap,
  });

  final AureliaColors colors;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final onCream = colors.id == AureliaThemeId.cream;
    final name = onCream ? const Color(0xFF2B1408) : const Color(0xFFFFF8F2);
    final sub = switch (colors.id) {
      AureliaThemeId.cream => const Color(0xFFE36A1C),
      AureliaThemeId.espresso => const Color(0xFFFF9A4D),
      AureliaThemeId.amber => const Color(0xFFFFF4E6),
    };
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.all(selected ? 3 : 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          color: selected ? const Color(0xFFFFF4E6) : Colors.transparent,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [colors.bgTop, colors.bgMid, colors.bgBottom],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: selected ? 0.22 : 0.08),
                blurRadius: selected ? 16 : 8,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: AureliaLockup(
              mark: 42, nameColor: name, subColor: sub, compact: true),
        ),
      ),
    );
  }
}

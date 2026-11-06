import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models.dart';

class DrinkArt extends StatelessWidget {
  const DrinkArt({super.key, required this.kind, this.size = 92});

  final ItemKind kind;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _DrinkPainter(kind)),
    );
  }
}

class _DrinkPainter extends CustomPainter {
  _DrinkPainter(this.kind);
  final ItemKind kind;

  @override
  void paint(Canvas canvas, Size size) {
    switch (kind) {
      case ItemKind.iced:
      case ItemKind.cold:
        _glass(canvas, size, iced: kind == ItemKind.iced);
      case ItemKind.espresso:
        _espresso(canvas, size);
      case ItemKind.bake:
        _bake(canvas, size);
      case ItemKind.beans:
        _beans(canvas, size);
      case ItemKind.milk:
        _milkCup(canvas, size);
    }
  }

  void _glass(Canvas canvas, Size size, {required bool iced}) {
    final w = size.width;
    final h = size.height;
    final body = Path()
      ..moveTo(w * 0.28, h * 0.12)
      ..lineTo(w * 0.72, h * 0.12)
      ..lineTo(w * 0.66, h * 0.9)
      ..quadraticBezierTo(w * 0.5, h * 0.98, w * 0.34, h * 0.9)
      ..close();
    canvas.drawPath(body, Paint()..color = const Color(0xFF5A2E14));
    canvas.save();
    canvas.clipPath(body);
    final milk = Path()
      ..moveTo(w * 0.22, h * 0.48)
      ..quadraticBezierTo(w * 0.4, h * 0.4, w * 0.55, h * 0.5)
      ..quadraticBezierTo(w * 0.7, h * 0.58, w * 0.8, h * 0.46)
      ..lineTo(w * 0.8, h)
      ..lineTo(w * 0.2, h)
      ..close();
    canvas.drawPath(
      milk,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF6EAD8), Color(0xFFE2CBA6)],
        ).createShader(Offset.zero & size),
    );
    if (iced) {
      final ice = Paint()
        ..color = const Color(0x66FFFFFF)
        ..style = PaintingStyle.fill;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.32, h * 0.2, w * 0.18, h * 0.14),
          const Radius.circular(4),
        ),
        ice,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.52, h * 0.28, w * 0.16, h * 0.12),
          const Radius.circular(4),
        ),
        ice,
      );
    }
    canvas.restore();
    canvas.drawPath(
      body,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = const Color(0x80FFFFFF),
    );
    canvas.drawLine(
      Offset(w * 0.36, h * 0.22),
      Offset(w * 0.38, h * 0.78),
      Paint()
        ..color = const Color(0x99FFFFFF)
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
  }

  void _milkCup(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cup = Path()
      ..moveTo(w * 0.22, h * 0.32)
      ..lineTo(w * 0.74, h * 0.32)
      ..cubicTo(w * 0.74, h * 0.7, w * 0.66, h * 0.86, w * 0.48, h * 0.86)
      ..cubicTo(w * 0.3, h * 0.86, w * 0.22, h * 0.7, w * 0.22, h * 0.32)
      ..close();
    canvas.drawPath(
      cup,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFFFFFFF), Color(0xFFEDE3D4), Color(0xFFCDBFAA)],
        ).createShader(Offset.zero & size),
    );
    final handle = Path()
      ..moveTo(w * 0.7, h * 0.42)
      ..cubicTo(w * 0.96, h * 0.4, w * 0.96, h * 0.72, w * 0.68, h * 0.74);
    canvas.drawPath(
      handle,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.07
        ..strokeCap = StrokeCap.round
        ..color = const Color(0xFFEDE3D4),
    );
    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(w * 0.48, h * 0.32),
          width: w * 0.52,
          height: h * 0.12),
      Paint()..color = const Color(0xFF5A2E14),
    );
    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(w * 0.48, h * 0.31),
          width: w * 0.22,
          height: h * 0.05),
      Paint()..color = const Color(0xFFF3E3C9),
    );
  }

  void _espresso(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(0.72);
    canvas.translate(size.width * 0.18, size.height * 0.22);
    _milkCup(canvas, size);
    canvas.restore();
  }

  void _bake(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final p = Path()
      ..moveTo(w * 0.18, h * 0.62)
      ..quadraticBezierTo(w * 0.28, h * 0.28, w * 0.55, h * 0.34)
      ..quadraticBezierTo(w * 0.86, h * 0.4, w * 0.78, h * 0.66)
      ..quadraticBezierTo(w * 0.5, h * 0.78, w * 0.18, h * 0.62)
      ..close();
    canvas.drawPath(p, Paint()..color = const Color(0xFFC9843A));
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.32, h * 0.55)
        ..quadraticBezierTo(w * 0.5, h * 0.42, w * 0.68, h * 0.56),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = const Color(0xFF8A4B16)
        ..strokeCap = StrokeCap.round,
    );
  }

  void _beans(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.28, h * 0.16, w * 0.44, h * 0.7),
        Radius.circular(w * 0.08),
      ),
      Paint()..color = const Color(0xFF4A2411),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.28, h * 0.16, w * 0.44, h * 0.16),
        Radius.circular(w * 0.06),
      ),
      Paint()..color = const Color(0xFF6B3418),
    );
    final bean = Paint()..color = const Color(0xFF2A1208);
    canvas.drawOval(
        Rect.fromCenter(
            center: Offset(w * 0.42, h * 0.5),
            width: w * 0.12,
            height: h * 0.08),
        bean);
    canvas.drawOval(
        Rect.fromCenter(
            center: Offset(w * 0.56, h * 0.58),
            width: w * 0.12,
            height: h * 0.08),
        bean);
    canvas.drawOval(
        Rect.fromCenter(
            center: Offset(w * 0.46, h * 0.66),
            width: w * 0.1,
            height: h * 0.07),
        bean);
  }

  @override
  bool shouldRepaint(covariant _DrinkPainter oldDelegate) =>
      oldDelegate.kind != kind;
}

class StreetMap extends StatelessWidget {
  const StreetMap({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomPaint(
      painter: _MapPainter(),
      child: SizedBox.expand(),
    );
  }
}

class _MapPainter extends CustomPainter {
  const _MapPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFC45A1A), Color(0xFF8A320C)],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bg);

    final road = Paint()
      ..color = const Color(0xFF5C220C)
      ..strokeWidth = 18
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final thin = Paint()
      ..color = const Color(0x665C220C)
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(0, size.height * 0.28),
        Offset(size.width, size.height * 0.36), thin);
    canvas.drawLine(Offset(size.width * 0.2, 0),
        Offset(size.width * 0.32, size.height), thin);
    canvas.drawLine(Offset(size.width * 0.7, 0),
        Offset(size.width * 0.55, size.height), thin);

    final route = Path()
      ..moveTo(size.width * 0.18, size.height * 0.22)
      ..cubicTo(
        size.width * 0.4,
        size.height * 0.18,
        size.width * 0.42,
        size.height * 0.48,
        size.width * 0.62,
        size.height * 0.42,
      )
      ..cubicTo(
        size.width * 0.78,
        size.height * 0.38,
        size.width * 0.7,
        size.height * 0.62,
        size.width * 0.74,
        size.height * 0.7,
      );
    canvas.drawPath(route, road);

    final dash = Paint()
      ..color = const Color(0xFFFFD7A8)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawPath(route, dash);

    _pin(canvas, Offset(size.width * 0.18, size.height * 0.22),
        const Color(0xFFFFF4E6));
    _pin(canvas, Offset(size.width * 0.74, size.height * 0.7),
        const Color(0xFFFF9A4D));

    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.4),
      10,
      Paint()..color = const Color(0xFFFFF4E6),
    );
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.4),
      16,
      Paint()
        ..color = const Color(0x55FFF4E6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  void _pin(Canvas canvas, Offset c, Color color) {
    canvas.drawCircle(c, 9, Paint()..color = color);
    canvas.drawCircle(c, 4, Paint()..color = const Color(0xFF5A1400));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class Sparkle extends StatelessWidget {
  const Sparkle(
      {super.key, this.size = 14, this.color = const Color(0xFFFF9A4D)});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _SparkPainter(color),
    );
  }
}

class _SparkPainter extends CustomPainter {
  _SparkPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final path = Path()
      ..moveTo(w / 2, 0)
      ..lineTo(w * 0.6, w * 0.4)
      ..lineTo(w, w / 2)
      ..lineTo(w * 0.6, w * 0.6)
      ..lineTo(w / 2, w)
      ..lineTo(w * 0.4, w * 0.6)
      ..lineTo(0, w / 2)
      ..lineTo(w * 0.4, w * 0.4)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _SparkPainter oldDelegate) =>
      oldDelegate.color != color;
}

class BeanGlyph extends StatelessWidget {
  const BeanGlyph({super.key, this.size = 28});
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size(size, size * 0.7), painter: _BeanPainter());
  }
}

class _BeanPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(-0.4);
    canvas.translate(-size.width / 2, -size.height / 2);
    canvas.drawOval(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF4A2411),
    );
    canvas.drawPath(
      Path()
        ..moveTo(size.width * 0.15, size.height * 0.7)
        ..cubicTo(
          size.width * 0.4,
          size.height * 0.2,
          size.width * 0.6,
          size.height * 0.8,
          size.width * 0.85,
          size.height * 0.3,
        ),
      Paint()
        ..color = const Color(0xFF9A6038)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Soft floating beans used on the welcome scene.
class WelcomeScene extends StatelessWidget {
  const WelcomeScene({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: box.maxWidth * 0.18,
              top: 10,
              child: Container(
                width: 220,
                height: 220,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [Color(0x73FF9A4D), Color(0x00FF9A4D)],
                  ),
                ),
              ),
            ),
            const Positioned(left: 36, top: 18, child: BeanGlyph(size: 26)),
            const Positioned(right: 28, top: 70, child: BeanGlyph(size: 20)),
            const Positioned(right: 54, bottom: 36, child: BeanGlyph(size: 30)),
            const Positioned(left: 48, top: 120, child: Sparkle(size: 16)),
            const Positioned(right: 40, top: 150, child: Sparkle(size: 12)),
            Align(
              alignment: const Alignment(0.15, -0.15),
              child: Transform.rotate(
                angle: -0.08,
                child: const DrinkArt(kind: ItemKind.iced, size: 168),
              ),
            ),
            const Positioned(
              left: 8,
              bottom: 8,
              child: DrinkArt(kind: ItemKind.milk, size: 132),
            ),
          ],
        );
      },
    );
  }
}

class ConfettiBurst extends StatefulWidget {
  const ConfettiBurst({super.key});

  @override
  State<ConfettiBurst> createState() => _ConfettiBurstState();
}

class _ConfettiBurstState extends State<ConfettiBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..forward();

  late final List<_Bit> _bits = List.generate(18, (i) {
    final rnd = math.Random(i * 17 + 3);
    return _Bit(
      x: rnd.nextDouble(),
      delay: rnd.nextDouble() * 0.3,
      w: 6 + rnd.nextDouble() * 4,
      h: 8 + rnd.nextDouble() * 8,
      color: const [
        Color(0xFFFF9A4D),
        Color(0xFFF4EBDD),
        Color(0xFFC98F5A),
      ][i % 3],
    );
  });

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          return CustomPaint(
            painter: _ConfettiPainter(_bits, _c.value),
            child: const SizedBox.expand(),
          );
        },
      ),
    );
  }
}

class _Bit {
  _Bit(
      {required this.x,
      required this.delay,
      required this.w,
      required this.h,
      required this.color});
  final double x;
  final double delay;
  final double w;
  final double h;
  final Color color;
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.bits, this.t);
  final List<_Bit> bits;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    for (final b in bits) {
      final local = ((t - b.delay) / (1 - b.delay)).clamp(0.0, 1.0).toDouble();
      if (local <= 0) continue;
      final y = -20 + local * (size.height * 0.55);
      final x = b.x * size.width + math.sin(local * 6) * 12;
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(local * 4);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: b.w, height: b.h),
            const Radius.circular(2)),
        Paint()
          ..color =
              b.color.withValues(alpha: (1 - local).clamp(0.0, 1.0).toDouble()),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.t != t;
}

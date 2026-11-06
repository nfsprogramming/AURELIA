import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../theme.dart';

class AureliaBackdrop extends StatelessWidget {
  const AureliaBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [c.bgTop, c.bgMid, c.bgBottom],
          stops: const [0, 0.55, 1],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -80,
            top: -40,
            child: Container(
              width: 280,
              height: 220,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                    colors: [c.glow, c.glow.withValues(alpha: 0)]),
              ),
            ),
          ),
          Positioned(
            left: -100,
            bottom: -40,
            child: Container(
              width: 260,
              height: 220,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    c.glow.withValues(alpha: 0.55),
                    c.glow.withValues(alpha: 0)
                  ],
                ),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class Surface extends StatelessWidget {
  const Surface({
    super.key,
    required this.child,
    this.padding,
    this.radius = 22,
    this.color,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final box = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? c.surface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: c.line),
        boxShadow: c.dark
            ? null
            : [
                BoxShadow(
                  color: c.shadow,
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
      ),
      child: child,
    );
    if (onTap == null) return box;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: box,
      ),
    );
  }
}

class CircleButton extends StatelessWidget {
  const CircleButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.filled = false,
    this.semanticLabel,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool filled;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: filled ? c.accent : c.surface,
        shape: CircleBorder(
            side: BorderSide(color: filled ? Colors.transparent : c.line)),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(icon, color: filled ? c.onAccent : c.text, size: 20),
          ),
        ),
      ),
    );
  }
}

class PrimaryButton extends StatefulWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool expand;

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shine = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat();

  @override
  void dispose() {
    _shine.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final btn = SizedBox(
      height: 56,
      width: widget.expand ? double.infinity : null,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: widget.onPressed == null
              ? c.accent.withValues(alpha: 0.4)
              : c.accent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: c.accent.withValues(alpha: 0.28),
              blurRadius: 22,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedBuilder(
                animation: _shine,
                builder: (context, _) {
                  return Align(
                    alignment: Alignment(-1.6 + _shine.value * 3.2, 0),
                    child: Container(
                      width: 70,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0x00FFFFFF),
                            Color(0x88FFFFFF),
                            Color(0x00FFFFFF)
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              Text(
                widget.label,
                style:
                    AureliaType.sans(c.onAccent, 16, weight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
    return Opacity(
      opacity: widget.onPressed == null ? 0.7 : 1,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onPressed == null
              ? null
              : () {
                  HapticFeedback.lightImpact();
                  widget.onPressed!();
                },
          borderRadius: BorderRadius.circular(16),
          child: btn,
        ),
      ),
    );
  }
}

class AureliaNav extends StatelessWidget {
  const AureliaNav({super.key});

  static const _items = [
    (0, Icons.home_rounded, 'Home'),
    (1, Icons.local_cafe_rounded, 'Menu'),
    (2, Icons.storefront_rounded, 'Stores'),
    (3, Icons.auto_awesome_rounded, 'Rewards'),
    (4, Icons.person_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.app;
    final c = state.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.nav,
        border: Border(top: BorderSide(color: c.line)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              for (final item in _items)
                Expanded(
                  child: InkWell(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      state.setTab(item.$1);
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          item.$2,
                          size: 22,
                          color: state.tab == item.$1 ? c.accent : c.muted,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.$3,
                          style: AureliaType.sans(
                            state.tab == item.$1 ? c.accent : c.muted,
                            11,
                            weight: state.tab == item.$1
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class BagPill extends StatelessWidget {
  const BagPill({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.app;
    final c = state.colors;
    if (state.cart.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Material(
        color: c.accent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => Navigator.of(context).pushNamed('/bag'),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(Icons.shopping_bag_outlined, color: c.onAccent, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${state.count} item${state.count == 1 ? '' : 's'}  ·  ${inr(state.bagTotal)}',
                    style: AureliaType.sans(c.onAccent, 14,
                        weight: FontWeight.w700),
                  ),
                ),
                Text('View bag',
                    style: AureliaType.sans(c.onAccent, 13,
                        weight: FontWeight.w700)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class QtyStepper extends StatelessWidget {
  const QtyStepper({
    super.key,
    required this.qty,
    required this.onChanged,
    this.compact = false,
  });

  final int qty;
  final ValueChanged<int> onChanged;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final s = compact ? 26.0 : 34.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _dot(c, Icons.remove, () => onChanged(qty - 1), s, filled: false),
        SizedBox(
          width: compact ? 22 : 28,
          child: Text(
            '$qty',
            textAlign: TextAlign.center,
            style: AureliaType.display(c.text, compact ? 15 : 20),
          ),
        ),
        _dot(c, Icons.add, () => onChanged(qty + 1), s, filled: true),
      ],
    );
  }

  Widget _dot(AureliaColors c, IconData icon, VoidCallback onTap, double s,
      {required bool filled}) {
    return Material(
      color: filled ? c.accent : Colors.transparent,
      shape: CircleBorder(
          side: BorderSide(color: filled ? Colors.transparent : c.line)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: s,
          height: s,
          child: Icon(icon,
              size: compact ? 14 : 16, color: filled ? c.onAccent : c.text),
        ),
      ),
    );
  }
}

void toast(BuildContext context, String message) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
    ),
  );
}

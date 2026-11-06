import 'package:flutter/material.dart';

import '../app_state.dart';
import '../theme.dart';
import '../widgets/chrome.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.app;
    final c = state.colors;
    const perks = [
      (Icons.arrow_circle_up_rounded, 'Free size upgrade'),
      (Icons.cake_outlined, 'Birthday drink on us'),
      (Icons.wb_twilight_rounded, 'Early access to new brews'),
    ];
    final activity = [
      ...state.history.map((o) => ('Order #${o.number}', o.when, o.points)),
      ('Order #2041', 'Today', 48),
      ('Order #2036', 'Yesterday', 36),
      ('Free drink redeemed', 'Last week', -300),
    ];
    final into = state.points % 1500;
    final remain = (into == 0 && state.points > 0) ? 0 : 1500 - into;
    final progress = (into == 0 && state.points > 0) ? 1.0 : into / 1500;

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
      children: [
        Text('Rewards', style: AureliaType.display(c.text, 32)),
        const SizedBox(height: 16),
        Container(
          height: 200,
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFFB26B), Color(0xFFF0792B), Color(0xFFC2540F)],
              stops: [0, 0.6, 1],
            ),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x40C2540F),
                  blurRadius: 20,
                  offset: Offset(0, 10)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('AURELIA GOLD',
                  style: AureliaType.eyebrow(const Color(0xFF2B0F04))),
              const Spacer(),
              Text(
                _grouped(state.points),
                style: AureliaType.display(const Color(0xFF2B0F04), 52,
                    height: 0.95),
              ),
              const SizedBox(height: 4),
              Text(
                remain == 0
                    ? 'points · Platinum'
                    : 'points · $remain to Platinum',
                style: AureliaType.sans(const Color(0xFF2B0F04), 13,
                    weight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: const Color(0x402B0F04),
                  color: const Color(0xFF2B0F04),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text('Gold',
                      style: AureliaType.sans(const Color(0xFF2B0F04), 12,
                          weight: FontWeight.w700)),
                  const Spacer(),
                  Text('Platinum',
                      style: AureliaType.sans(const Color(0xFF2B0F04), 12,
                          weight: FontWeight.w700)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text('Your perks', style: AureliaType.display(c.text, 19)),
        const SizedBox(height: 12),
        Row(
          children: [
            for (var i = 0; i < perks.length; i++) ...[
              Expanded(
                child: Surface(
                  radius: 18,
                  padding: const EdgeInsets.all(12),
                  child: SizedBox(
                    height: 108,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(perks[i].$1, color: c.accent),
                        const Spacer(),
                        Text(
                          perks[i].$2,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: AureliaType.sans(c.text, 13,
                              weight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (i != perks.length - 1) const SizedBox(width: 8),
            ],
          ],
        ),
        const SizedBox(height: 22),
        Text('Recent activity', style: AureliaType.display(c.text, 19)),
        const SizedBox(height: 8),
        for (final row in activity.take(5))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: c.accent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    row.$3 < 0
                        ? Icons.redeem_rounded
                        : Icons.local_cafe_outlined,
                    color: c.accent,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(row.$1,
                          style: AureliaType.sans(c.text, 14,
                              weight: FontWeight.w700)),
                      Text(row.$2, style: AureliaType.sans(c.muted, 12)),
                    ],
                  ),
                ),
                Text(
                  row.$3 < 0 ? '−${row.$3.abs()}' : '+${row.$3}',
                  style: AureliaType.sans(
                    row.$3 < 0 ? c.muted : c.accent,
                    15,
                    weight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  String _grouped(int n) {
    final s = n.abs().toString();
    if (s.length <= 3) return n < 0 ? '-$s' : s;
    final head = s.substring(0, s.length - 3);
    final tail = s.substring(s.length - 3);
    return '${n < 0 ? '-' : ''}$head,$tail';
  }
}

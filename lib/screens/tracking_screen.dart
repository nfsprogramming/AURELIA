import 'package:flutter/material.dart';

import '../app_state.dart';
import '../theme.dart';
import '../widgets/art.dart';
import '../widgets/chrome.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.app;
    final c = state.colors;
    final order = state.activeOrder;
    final steps = [
      ('Order received', '9:12', true),
      ('Brewing your coffee', '9:14', true),
      ('Out for delivery', '—', false),
      ('Delivered', '—', false),
    ];
    return Scaffold(
      backgroundColor: const Color(0xFF8A320C),
      body: Stack(
        children: [
          const Positioned.fill(child: StreetMap()),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 24, top: 8),
              child: CircleButton(
                icon: Icons.arrow_back_rounded,
                semanticLabel: 'Back',
                onTap: () => Navigator.pop(context),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              constraints: const BoxConstraints(maxHeight: 520),
              decoration: BoxDecoration(
                color: c.sheet,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(32)),
                border: Border.all(color: c.line),
              ),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                shrinkWrap: true,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: c.muted.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Estimated arrival',
                              style: AureliaType.sans(c.muted, 12)),
                          Text.rich(
                            TextSpan(
                              text: '${state.etaMin} ',
                              style: AureliaType.display(c.text, 40),
                              children: [
                                TextSpan(
                                    text: 'min',
                                    style: AureliaType.display(c.text, 20)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: c.accent.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text('Brewing',
                            style: AureliaType.sans(c.accent, 13,
                                weight: FontWeight.w700)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  for (var i = 0; i < steps.length; i++)
                    _step(c, steps[i].$1, steps[i].$2, steps[i].$3,
                        pulse: i == 1),
                  const SizedBox(height: 8),
                  Surface(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: c.dark
                                ? const Color(0xFF7A2D0C)
                                : c.accent.withValues(alpha: 0.16),
                          ),
                          child:
                              Icon(Icons.two_wheeler_rounded, color: c.accent),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Your rider',
                                  style: AureliaType.sans(c.text, 15,
                                      weight: FontWeight.w700)),
                              Text('Assigned shortly',
                                  style: AureliaType.sans(c.muted, 12)),
                            ],
                          ),
                        ),
                        CircleButton(
                          icon: Icons.chat_bubble_outline_rounded,
                          semanticLabel: 'Message rider',
                          onTap: () => toast(context,
                              "We'll connect you once a rider is assigned."),
                        ),
                        const SizedBox(width: 8),
                        CircleButton(
                          icon: Icons.call_rounded,
                          semanticLabel: 'Call rider',
                          filled: true,
                          onTap: () => toast(context,
                              "We'll connect you once a rider is assigned."),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Text(
                        '${order?.lines.length ?? state.count} items · ${order?.payment ?? state.payment}',
                        style: AureliaType.sans(c.muted, 14),
                      ),
                      const Spacer(),
                      Text(inr(order?.total ?? state.total),
                          style: AureliaType.sans(c.text, 16,
                              weight: FontWeight.w700)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _step(AureliaColors c, String title, String time, bool done,
      {bool pulse = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Opacity(
        opacity: done ? 1 : 0.6,
        child: Row(
          children: [
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done ? c.accent : Colors.transparent,
                border: Border.all(
                    color: done ? c.accent : c.muted.withValues(alpha: 0.5),
                    width: 1.5),
                boxShadow: pulse
                    ? [
                        BoxShadow(
                            color: c.accent.withValues(alpha: 0.45),
                            blurRadius: 10)
                      ]
                    : null,
              ),
              child: done
                  ? Icon(Icons.check_rounded, size: 14, color: c.onAccent)
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
                child: Text(title,
                    style:
                        AureliaType.sans(c.text, 15, weight: FontWeight.w700))),
            Text(time, style: AureliaType.sans(c.muted, 12)),
          ],
        ),
      ),
    );
  }
}

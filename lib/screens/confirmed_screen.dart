import 'package:flutter/material.dart';

import '../app_state.dart';
import '../theme.dart';
import '../widgets/art.dart';
import '../widgets/chrome.dart';

class ConfirmedScreen extends StatelessWidget {
  const ConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.app;
    final c = state.colors;
    final order = state.activeOrder;
    final lines =
        order?.lines ?? const ['Caramel Cloud Iced Latte', 'Flat White'];
    final total = order?.total ?? 480;
    final number = order?.number ?? 2041;
    return AureliaBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Stack(
            children: [
              const ConfettiBurst(),
              ListView(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                children: [
                  Center(
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                          color: c.accent, shape: BoxShape.circle),
                      child: Icon(Icons.check_rounded,
                          color: c.onAccent, size: 34),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Order\nplaced',
                      textAlign: TextAlign.center,
                      style: AureliaType.display(c.text, 40)),
                  const SizedBox(height: 8),
                  Text(
                    'We are brewing it now.',
                    textAlign: TextAlign.center,
                    style: AureliaType.sans(c.muted, 15),
                  ),
                  const SizedBox(height: 22),
                  _Ticket(
                      number: number,
                      lines: lines,
                      total: total,
                      payment: state.paymentShort,
                      eta: state.etaMin),
                  const SizedBox(height: 18),
                  PrimaryButton(
                    label: 'Track order',
                    onPressed: () => Navigator.pushNamed(context, '/tracking'),
                  ),
                  TextButton(
                    onPressed: () {
                      state.setTab(0);
                      Navigator.popUntil(context, (r) => r.isFirst);
                    },
                    child: Text('Back to home',
                        style: AureliaType.sans(c.text, 15,
                            weight: FontWeight.w700)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Ticket extends StatelessWidget {
  const _Ticket({
    required this.number,
    required this.lines,
    required this.total,
    required this.payment,
    required this.eta,
  });

  final int number;
  final List<String> lines;
  final int total;
  final String payment;
  final int eta;

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF2B1408);
    const muted = Color(0xFF7A5344);
    const paper = Color(0xFFF6EFE4);
    return Container(
      decoration: BoxDecoration(
        color: paper,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
              color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 12))
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ORDER', style: AureliaType.eyebrow(muted)),
                    Text('#$number', style: AureliaType.display(ink, 26)),
                  ],
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('ARRIVES IN', style: AureliaType.eyebrow(muted)),
                    Text('$eta min', style: AureliaType.display(ink, 26)),
                  ],
                ),
              ],
            ),
          ),
          const _Perforation(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Column(
              children: [
                for (final line in lines)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Expanded(
                            child: Text(line,
                                style: AureliaType.sans(ink, 14,
                                    weight: FontWeight.w700))),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
            child: Row(
              children: [
                Expanded(
                  child: Text('Total · $payment',
                      style: AureliaType.sans(muted, 13)),
                ),
                Text(inr(total), style: AureliaType.display(ink, 26)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              'AUR-$number',
              style: AureliaType.sans(muted, 12,
                  weight: FontWeight.w700, letterSpacing: 3),
            ),
          ),
        ],
      ),
    );
  }
}

class _Perforation extends StatelessWidget {
  const _Perforation();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 18,
      child: Row(
        children: [
          const _Notch(left: true),
          Expanded(
            child: LayoutBuilder(
              builder: (context, box) {
                final n = (box.maxWidth / 10).floor();
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    n,
                    (_) => Container(
                        width: 5, height: 1.4, color: const Color(0xFFC9B39A)),
                  ),
                );
              },
            ),
          ),
          const _Notch(left: false),
        ],
      ),
    );
  }
}

class _Notch extends StatelessWidget {
  const _Notch({required this.left});
  final bool left;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      width: 14,
      height: 18,
      decoration: BoxDecoration(
        color: c.bgMid,
        borderRadius: BorderRadius.horizontal(
          left: left ? Radius.zero : const Radius.circular(12),
          right: left ? const Radius.circular(12) : Radius.zero,
        ),
      ),
    );
  }
}

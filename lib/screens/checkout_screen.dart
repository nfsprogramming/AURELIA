import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../theme.dart';
import '../widgets/chrome.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.app;
    final c = state.colors;
    return AureliaBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                child: Row(
                  children: [
                    CircleButton(
                      icon: Icons.arrow_back_rounded,
                      semanticLabel: 'Back',
                      onTap: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Text('Checkout',
                          textAlign: TextAlign.center,
                          style: AureliaType.display(c.text, 20)),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 18, 24, 16),
                  children: [
                    Surface(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('DELIVER TO',
                                    style: AureliaType.eyebrow(c.accent)),
                                const SizedBox(height: 6),
                                Text(state.address,
                                    style: AureliaType.sans(c.text, 15,
                                        weight: FontWeight.w700)),
                                const SizedBox(height: 2),
                                Text(state.landmark,
                                    style: AureliaType.sans(c.muted, 12)),
                                const SizedBox(height: 6),
                                Text('Brewing at ${state.store.name}',
                                    style: AureliaType.sans(c.muted, 12)),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () => _editAddress(context),
                            child: Text('Change',
                                style: AureliaType.sans(c.accent, 13,
                                    weight: FontWeight.w700)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Surface(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      child: Row(
                        children: [
                          Icon(Icons.schedule_rounded, color: c.accent),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(state.etaCopy,
                                    style: AureliaType.sans(c.text, 15,
                                        weight: FontWeight.w700)),
                                Text('${state.slot} delivery',
                                    style: AureliaType.sans(c.muted, 12)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text('Payment method',
                        style: AureliaType.display(c.text, 18)),
                    const SizedBox(height: 10),
                    _pay(context, 'Cash on delivery', 'Pay when it arrives',
                        Icons.payments_outlined),
                    const SizedBox(height: 8),
                    _pay(context, 'UPI', 'Pay with any UPI app',
                        Icons.account_balance_rounded),
                    const SizedBox(height: 8),
                    _pay(context, 'Card', 'Credit or debit card',
                        Icons.credit_card_rounded),
                    const SizedBox(height: 20),
                    Text('Tip your rider',
                        style: AureliaType.display(c.text, 18)),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        for (final tip in [0, 10, 20, 30]) ...[
                          Expanded(child: _tip(context, tip)),
                          if (tip != 30) const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(24, 14, 24, 12),
                decoration: BoxDecoration(
                  color: c.nav,
                  border: Border(top: BorderSide(color: c.line)),
                ),
                child: SafeArea(
                  top: false,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text('Total · ${state.paymentShort}',
                              style: AureliaType.sans(c.muted, 13)),
                          const Spacer(),
                          Text(inr(state.total),
                              style: AureliaType.display(c.text, 24)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SlideToBuy(
                        onConfirmed: () {
                          state.placeOrder();
                          Navigator.pushNamedAndRemoveUntil(
                              context, '/confirmed', (r) => r.isFirst);
                        },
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

  Widget _pay(BuildContext context, String title, String sub, IconData icon) {
    final state = context.app;
    final c = state.colors;
    final on = state.payment == title;
    return Material(
      color: on ? c.accent.withValues(alpha: 0.14) : c.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => state.setPayment(title),
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: on ? c.accent : c.line),
          ),
          child: Row(
            children: [
              Icon(icon, color: c.accent),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: AureliaType.sans(c.text, 15,
                            weight: FontWeight.w700)),
                    Text(sub, style: AureliaType.sans(c.muted, 12)),
                  ],
                ),
              ),
              Container(
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: on ? c.accent : c.muted.withValues(alpha: 0.5),
                      width: 2),
                ),
                child: on
                    ? Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                            color: c.accent, shape: BoxShape.circle),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tip(BuildContext context, int value) {
    final state = context.app;
    final c = state.colors;
    final on = state.tip == value;
    return Material(
      color: on ? c.accent : c.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => state.setTip(value),
        child: Container(
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: on ? c.accent : c.line),
          ),
          child: Text(
            value == 0 ? 'None' : inr(value),
            style: AureliaType.sans(on ? c.onAccent : c.text, 14,
                weight: FontWeight.w700),
          ),
        ),
      ),
    );
  }

  Future<void> _editAddress(BuildContext context) async {
    final state = context.app;
    final c = state.colors;
    final address = TextEditingController(text: state.address);
    final note = TextEditingController(text: state.landmark);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: c.sheet,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (ctx) {
        InputDecoration deco(String hint) => InputDecoration(
              hintText: hint,
              hintStyle: AureliaType.sans(c.muted, 14),
              filled: true,
              fillColor: c.field,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: c.line)),
            );
        return Padding(
          padding: EdgeInsets.fromLTRB(
              24, 18, 24, 18 + MediaQuery.of(ctx).viewInsets.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Deliver to', style: AureliaType.display(c.text, 24)),
              const SizedBox(height: 12),
              TextField(
                  controller: address,
                  style: AureliaType.sans(c.text, 15),
                  decoration: deco('Address')),
              const SizedBox(height: 10),
              TextField(
                  controller: note,
                  style: AureliaType.sans(c.text, 15),
                  decoration: deco('Landmark or notes')),
              const SizedBox(height: 14),
              PrimaryButton(
                label: 'Save',
                onPressed: () {
                  state.updateProfile(
                      nextName: state.name,
                      nextAddress: address.text,
                      nextLandmark: note.text);
                  Navigator.pop(ctx);
                },
              ),
            ],
          ),
        );
      },
    );
    address.dispose();
    note.dispose();
  }
}

class SlideToBuy extends StatefulWidget {
  const SlideToBuy({super.key, required this.onConfirmed});
  final VoidCallback onConfirmed;

  @override
  State<SlideToBuy> createState() => _SlideToBuyState();
}

class _SlideToBuyState extends State<SlideToBuy> {
  double _dx = 0;
  bool _done = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return LayoutBuilder(
      builder: (context, box) {
        const knob = 56.0;
        final max = (box.maxWidth - knob - 8).clamp(1, 1000).toDouble();
        return Container(
          height: 64,
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: c.line),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 4,
                top: 4,
                bottom: 4,
                width: _dx + knob,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(99),
                    gradient: const LinearGradient(
                        colors: [Color(0xFFFF7A1F), Color(0xFFFF9A4D)]),
                  ),
                ),
              ),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(width: 36),
                    Text(
                      _done ? 'Placing order' : 'Slide to buy',
                      style:
                          AureliaType.sans(c.text, 15, weight: FontWeight.w700),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.keyboard_double_arrow_right_rounded,
                        color: c.accent, size: 18),
                  ],
                ),
              ),
              Positioned(
                left: 4 + _dx,
                top: 4,
                child: GestureDetector(
                  onHorizontalDragUpdate: _done
                      ? null
                      : (d) => setState(() =>
                          _dx = (_dx + d.delta.dx).clamp(0, max).toDouble()),
                  onHorizontalDragEnd: (_) {
                    if (_dx > max * 0.82) {
                      setState(() {
                        _dx = max;
                        _done = true;
                      });
                      HapticFeedback.mediumImpact();
                      Future.delayed(const Duration(milliseconds: 280), () {
                        if (mounted) widget.onConfirmed();
                      });
                    } else {
                      setState(() => _dx = 0);
                    }
                  },
                  child: Container(
                    width: knob,
                    height: knob,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF4EBDD),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_forward_rounded,
                        color: Color(0xFF5A1400)),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

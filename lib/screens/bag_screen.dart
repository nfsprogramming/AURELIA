import 'package:flutter/material.dart';

import '../app_state.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/art.dart';
import '../widgets/chrome.dart';

class BagScreen extends StatefulWidget {
  const BagScreen({super.key});

  @override
  State<BagScreen> createState() => _BagScreenState();
}

class _BagScreenState extends State<BagScreen> {
  final _code = TextEditingController(text: 'AURELIA');

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.app;
    final c = state.colors;
    final sweets = [itemById('croissant'), itemById('brownie')];
    return AureliaBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('Your bag',
                            style: AureliaType.display(c.text, 32)),
                        const SizedBox(width: 10),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            '${state.count} item${state.count == 1 ? '' : 's'}',
                            style: AureliaType.sans(c.muted, 13),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final slot in ['ASAP', 'In 30 min', 'In 1 hour'])
                          ChoiceChip(
                            label: Text(slot),
                            selected: state.slot == slot,
                            onSelected: (_) => state.setSlot(slot),
                            labelStyle: AureliaType.sans(
                              state.slot == slot ? c.onAccent : c.text,
                              13,
                              weight: FontWeight.w700,
                            ),
                            selectedColor: c.accent,
                            backgroundColor: c.surface,
                            side: BorderSide(
                                color: state.slot == slot ? c.accent : c.line),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(99)),
                            showCheckmark: false,
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (state.cart.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 28),
                        child: Column(
                          children: [
                            const DrinkArt(kind: ItemKind.milk, size: 96),
                            const SizedBox(height: 12),
                            Text('Your bag is empty',
                                style: AureliaType.display(c.text, 22)),
                            const SizedBox(height: 6),
                            Text('The menu is still warm.',
                                style: AureliaType.sans(c.muted, 14)),
                          ],
                        ),
                      )
                    else
                      for (final line in state.cart) ...[
                        Surface(
                          padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                          child: Row(
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: c.accent.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: DrinkArt(kind: line.item.kind, size: 48),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(line.item.name,
                                        style: AureliaType.sans(c.text, 15,
                                            weight: FontWeight.w700)),
                                    if (line.options.summary.isNotEmpty)
                                      Text(line.options.summary,
                                          style: AureliaType.sans(c.muted, 12)),
                                    const SizedBox(height: 6),
                                    Text(inr(line.total),
                                        style: AureliaType.sans(c.accent, 16,
                                            weight: FontWeight.w700)),
                                  ],
                                ),
                              ),
                              QtyStepper(
                                qty: line.qty,
                                compact: true,
                                onChanged: (v) => state.setQty(line, v),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    const SizedBox(height: 8),
                    Text('Add something sweet',
                        style: AureliaType.display(c.text, 17)),
                    const SizedBox(height: 10),
                    for (final item in sweets) ...[
                      Surface(
                        radius: 18,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: c.accent.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: DrinkArt(kind: item.kind, size: 32),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name,
                                      style: AureliaType.sans(c.text, 14,
                                          weight: FontWeight.w700)),
                                  Text(inr(item.price),
                                      style: AureliaType.sans(c.accent, 13,
                                          weight: FontWeight.w700)),
                                ],
                              ),
                            ),
                            Material(
                              color: c.accent,
                              shape: const CircleBorder(),
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: () {
                                  state.addQuick(item);
                                  toast(context, '${item.name} added');
                                },
                                child: SizedBox(
                                  width: 30,
                                  height: 30,
                                  child: Icon(Icons.add,
                                      size: 16, color: c.onAccent),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    const SizedBox(height: 8),
                    Container(
                      height: 52,
                      padding: const EdgeInsets.only(left: 16, right: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border:
                            Border.all(color: c.line, style: BorderStyle.solid),
                        color: c.field,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _code,
                              style: AureliaType.sans(c.text, 14,
                                  weight: FontWeight.w700),
                              cursorColor: c.accent,
                              decoration: InputDecoration(
                                isCollapsed: true,
                                border: InputBorder.none,
                                hintText: 'Promo code',
                                hintStyle: AureliaType.sans(c.muted, 14),
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => state.applyPromo(_code.text),
                            child: Text(
                              state.promo ? 'Applied' : 'Apply',
                              style: AureliaType.sans(c.accent, 14,
                                  weight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (state.promoError != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(state.promoError!,
                            style:
                                AureliaType.sans(const Color(0xFFFFB4A8), 12)),
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text('AURELIA takes ₹40 off.',
                            style: AureliaType.sans(c.muted, 12)),
                      ),
                    const SizedBox(height: 16),
                    _row(c, 'Subtotal', inr(state.subtotal), muted: true),
                    if (state.discount > 0)
                      _row(c, 'Discount', '−₹${state.discount}', accent: true),
                    _row(c, 'Delivery', inr(state.delivery), muted: true),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text('Total',
                            style: AureliaType.sans(c.text, 15,
                                weight: FontWeight.w700)),
                        const Spacer(),
                        Text(inr(state.bagTotal),
                            style: AureliaType.display(c.text, 26)),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
                child: PrimaryButton(
                  label: 'Checkout',
                  onPressed: state.cart.isEmpty
                      ? null
                      : () => Navigator.pushNamed(context, '/checkout'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(AureliaColors c, String label, String value,
      {bool muted = false, bool accent = false}) {
    final color = accent ? c.accent : (muted ? c.muted : c.text);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(label, style: AureliaType.sans(color, 14)),
          const Spacer(),
          Text(value,
              style: AureliaType.sans(color, 14, weight: FontWeight.w700)),
        ],
      ),
    );
  }
}

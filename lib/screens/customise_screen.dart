import 'package:flutter/material.dart';

import '../app_state.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/art.dart';
import '../widgets/chrome.dart';

class CustomiseScreen extends StatefulWidget {
  const CustomiseScreen({super.key, required this.item});

  final MenuItem item;

  @override
  State<CustomiseScreen> createState() => _CustomiseScreenState();
}

class _CustomiseScreenState extends State<CustomiseScreen> {
  String size = 'Medium';
  int shots = 2;
  String milk = 'Oat milk';
  String sweetness = 'Medium';
  int qty = 1;
  bool saved = false;

  @override
  void initState() {
    super.initState();
    if (widget.item.kind == ItemKind.espresso) {
      shots = 1;
      milk = '';
    }
    if (!widget.item.isDrink) {
      size = '';
      shots = 0;
      milk = '';
      sweetness = '';
    }
  }

  LineOptions get options =>
      LineOptions(size: size, shots: shots, milk: milk, sweetness: sweetness);

  int get unit => widget.item.price + options.extraFor(widget.item);

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final item = widget.item;
    return AureliaBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
                  children: [
                    Row(
                      children: [
                        CircleButton(
                          icon: Icons.arrow_back_rounded,
                          semanticLabel: 'Back',
                          onTap: () => Navigator.pop(context),
                        ),
                        const Spacer(),
                        CircleButton(
                          icon: saved
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          semanticLabel: 'Save',
                          filled: saved,
                          onTap: () => setState(() => saved = !saved),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Center(child: DrinkArt(kind: item.kind, size: 180)),
                    const SizedBox(height: 8),
                    Text(item.name, style: AureliaType.display(c.text, 28)),
                    const SizedBox(height: 6),
                    Text(item.blurb,
                        style: AureliaType.sans(c.muted, 13, height: 1.45)),
                    const SizedBox(height: 18),
                    if (item.isDrink) ...[
                      Text('SIZE', style: AureliaType.eyebrow(c.accent)),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          for (final option in sizeOptions) ...[
                            Expanded(child: _sizeCard(option.$1, option.$2)),
                            if (option.$1 != 'Large') const SizedBox(width: 8),
                          ],
                        ],
                      ),
                      const SizedBox(height: 12),
                      Surface(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('SHOTS',
                                    style: AureliaType.eyebrow(c.accent)),
                                const SizedBox(height: 4),
                                Text(
                                    shots == 1 ? 'Single' : 'Double and beyond',
                                    style: AureliaType.sans(c.muted, 12)),
                              ],
                            ),
                            const Spacer(),
                            QtyStepper(
                              qty: shots,
                              onChanged: (v) => setState(
                                  () => shots = v < 1 ? 1 : (v > 4 ? 4 : v)),
                            ),
                          ],
                        ),
                      ),
                      if (item.kind != ItemKind.espresso) ...[
                        const SizedBox(height: 12),
                        Surface(
                          padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
                          onTap: _pickMilk,
                          child: Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('MILK',
                                      style: AureliaType.eyebrow(c.accent)),
                                  const SizedBox(height: 4),
                                  Text(milk,
                                      style: AureliaType.sans(c.text, 16,
                                          weight: FontWeight.w700)),
                                ],
                              ),
                              const Spacer(),
                              Icon(Icons.chevron_right_rounded, color: c.muted),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Surface(
                          padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text('SWEETNESS',
                                      style: AureliaType.eyebrow(c.accent)),
                                  const Spacer(),
                                  Text(sweetness,
                                      style: AureliaType.sans(c.text, 13,
                                          weight: FontWeight.w700)),
                                ],
                              ),
                              SliderTheme(
                                data: SliderTheme.of(context).copyWith(
                                  activeTrackColor: c.accent,
                                  inactiveTrackColor:
                                      c.text.withValues(alpha: 0.15),
                                  thumbColor: c.dark
                                      ? const Color(0xFFF4EBDD)
                                      : Colors.white,
                                  overlayColor:
                                      c.accent.withValues(alpha: 0.15),
                                  trackHeight: 6,
                                ),
                                child: Slider(
                                  value: sweetnessStops
                                      .indexOf(sweetness)
                                      .toDouble(),
                                  min: 0,
                                  max: 4,
                                  divisions: 4,
                                  onChanged: (v) => setState(() =>
                                      sweetness = sweetnessStops[v.round()]),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ] else
                      Surface(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          item.kind == ItemKind.beans
                              ? 'Whole bean, roasted this week. Ground on request at the bar.'
                              : 'Baked this morning. Best alongside something hot.',
                          style: AureliaType.sans(c.muted, 14, height: 1.45),
                        ),
                      ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
                decoration: BoxDecoration(
                  color: c.nav,
                  border: Border(top: BorderSide(color: c.line)),
                ),
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: c.line),
                        ),
                        child: QtyStepper(
                            qty: qty,
                            onChanged: (v) => setState(
                                () => qty = v < 1 ? 1 : (v > 9 ? 9 : v))),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: PrimaryButton(
                          label: 'Add to bag · ${inr(unit * qty)}',
                          onPressed: () {
                            context.app.addLine(item, options, qty);
                            toast(context, '${item.name} is in your bag');
                            Navigator.pop(context);
                          },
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

  Widget _sizeCard(String label, String oz) {
    final c = context.colors;
    final on = size == label;
    return Material(
      color: on ? c.accent.withValues(alpha: 0.14) : c.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => setState(() => size = label),
        child: Container(
          height: 84,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border:
                Border.all(color: on ? c.accent : c.line, width: on ? 1.5 : 1),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(label,
                  style: AureliaType.sans(c.text, 13, weight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(oz, style: AureliaType.sans(c.muted, 11)),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickMilk() async {
    final c = context.colors;
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: c.sheet,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Text('Milk', style: AureliaType.display(c.text, 22)),
              for (final option in milkOptions)
                ListTile(
                  title: Text(option,
                      style: AureliaType.sans(c.text, 16,
                          weight: FontWeight.w700)),
                  trailing: option == milk
                      ? Icon(Icons.check_rounded, color: c.accent)
                      : null,
                  onTap: () => Navigator.pop(ctx, option),
                ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
    if (picked != null) setState(() => milk = picked);
  }
}

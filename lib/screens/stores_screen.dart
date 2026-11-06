import 'package:flutter/material.dart';

import '../app_state.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/art.dart';
import '../widgets/chrome.dart';

class StoresScreen extends StatefulWidget {
  const StoresScreen({super.key});

  @override
  State<StoresScreen> createState() => _StoresScreenState();
}

class _StoresScreenState extends State<StoresScreen> {
  String filter = 'Open now';
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.app;
    final c = state.colors;
    final q = _search.text.trim().toLowerCase();
    final list = stores.where((s) {
      if (q.isEmpty) return true;
      return s.name.toLowerCase().contains(q) ||
          s.address.toLowerCase().contains(q);
    }).toList();

    return Column(
      children: [
        Expanded(
          flex: 4,
          child: Stack(
            children: [
              const Positioned.fill(child: StreetMap()),
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                  child: Column(
                    children: [
                      Container(
                        height: 52,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: const Color(0xE6461605),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0x33F4EBDD)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.search_rounded,
                                color: Color(0xFFF4EBDD), size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: _search,
                                onChanged: (_) => setState(() {}),
                                style: AureliaType.sans(
                                    const Color(0xFFF4EBDD), 15),
                                cursorColor: const Color(0xFFFF9A4D),
                                decoration: InputDecoration(
                                  isCollapsed: true,
                                  border: InputBorder.none,
                                  hintText: 'Search location',
                                  hintStyle: AureliaType.sans(
                                      const Color(0xFFF0D2BC), 15),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 38,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            for (final chip in [
                              'Open now',
                              'Pickup',
                              'Dine in'
                            ])
                              Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChoiceChip(
                                  label: Text(chip),
                                  selected: filter == chip,
                                  showCheckmark: false,
                                  onSelected: (_) =>
                                      setState(() => filter = chip),
                                  labelStyle: AureliaType.sans(
                                    filter == chip
                                        ? const Color(0xFF2B0F04)
                                        : const Color(0xFFF4EBDD),
                                    13,
                                    weight: FontWeight.w700,
                                  ),
                                  selectedColor: const Color(0xFFFF9A4D),
                                  backgroundColor: const Color(0xD9461605),
                                  side: BorderSide(
                                    color: filter == chip
                                        ? const Color(0xFFFF9A4D)
                                        : const Color(0x40F4EBDD),
                                  ),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(99)),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 6,
          child: Container(
            decoration: BoxDecoration(
              color: c.dark ? const Color(0xFF3E1606) : c.bgTop,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(28)),
              border: Border(top: BorderSide(color: c.line)),
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 16),
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      color: c.muted.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                Text(
                  filter == 'Open now'
                      ? 'Open near you'
                      : '$filter · ${list.length} cafés',
                  style: AureliaType.sans(c.muted, 12, weight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                if (list.isEmpty)
                  Text('No cafés match that search.',
                      style: AureliaType.sans(c.muted, 14)),
                for (final spot in list) ...[
                  Surface(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 14),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: c.accent.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child:
                              Icon(Icons.storefront_rounded, color: c.accent),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(spot.name,
                                  style: AureliaType.sans(c.text, 15,
                                      weight: FontWeight.w700)),
                              Text('${spot.address} · ${spot.distance}',
                                  style: AureliaType.sans(c.muted, 12)),
                              const SizedBox(height: 2),
                              Text(spot.hours,
                                  style: AureliaType.sans(c.accent, 12,
                                      weight: FontWeight.w700)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Material(
                          color: state.storeId == spot.id ? c.text : c.accent,
                          borderRadius: BorderRadius.circular(99),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(99),
                            onTap: () {
                              state.selectStore(spot.id);
                              toast(context,
                                  '${spot.name} is your café for $filter.');
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 10),
                              child: Text(
                                state.storeId == spot.id
                                    ? 'Selected'
                                    : 'Select',
                                style: AureliaType.sans(
                                  state.storeId == spot.id
                                      ? c.bgTop
                                      : c.onAccent,
                                  13,
                                  weight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../app_state.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/art.dart';
import '../widgets/chrome.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.app;
    final c = state.colors;
    final q = state.search.trim().toLowerCase();
    final items = q.isEmpty
        ? catalog.where((e) => e.category == state.category).toList()
        : catalog
            .where((e) =>
                e.name.toLowerCase().contains(q) ||
                e.blurb.toLowerCase().contains(q) ||
                e.category.toLowerCase().contains(q))
            .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
      children: [
        Row(
          children: [
            Text('Our menu', style: AureliaType.display(c.text, 32)),
            const Spacer(),
            CircleButton(
              icon: Icons.shopping_bag_outlined,
              semanticLabel: 'Bag',
              onTap: () => Navigator.pushNamed(context, '/bag'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 92,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final cat = categories[i];
              final on = q.isEmpty && state.category == cat;
              final kind = switch (cat) {
                'Hot' => ItemKind.milk,
                'Iced' => ItemKind.iced,
                'Cold brew' => ItemKind.cold,
                'Bakes' => ItemKind.bake,
                _ => ItemKind.beans,
              };
              return Material(
                color: on ? c.accent : c.surface,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    state.setSearch('');
                    state.setCategory(cat);
                  },
                  child: SizedBox(
                    width: 72,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        DrinkArt(kind: kind, size: 32),
                        const SizedBox(height: 6),
                        Text(
                          cat == 'Cold brew' ? 'Cold' : cat,
                          style: AureliaType.sans(
                            on ? c.onAccent : c.text,
                            12,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        if (q.isNotEmpty) ...[
          const SizedBox(height: 14),
          Text('Results for “$q”',
              style: AureliaType.sans(c.muted, 13, weight: FontWeight.w700)),
        ],
        const SizedBox(height: 14),
        if (items.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 32),
            child: Text(
                'Nothing matches that. Try espresso, brownie, or beans.',
                style: AureliaType.sans(c.muted, 15)),
          ),
        for (final item in items) ...[
          Surface(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
            onTap: () =>
                Navigator.pushNamed(context, '/customise', arguments: item),
            child: Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: c.accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: DrinkArt(kind: item.kind, size: 56),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name,
                          style: AureliaType.sans(c.text, 16,
                              weight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(item.blurb, style: AureliaType.sans(c.muted, 12)),
                      const SizedBox(height: 6),
                      Text(inr(item.price),
                          style: AureliaType.sans(c.accent, 16,
                              weight: FontWeight.w700)),
                    ],
                  ),
                ),
                _Add(onTap: () {
                  if (item.isDrink) {
                    Navigator.pushNamed(context, '/customise', arguments: item);
                  } else {
                    state.addQuick(item);
                    toast(context, '${item.name} added to your bag');
                  }
                }),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _Add extends StatelessWidget {
  const _Add({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: c.accent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
            width: 32,
            height: 32,
            child: Icon(Icons.add, size: 18, color: c.onAccent)),
      ),
    );
  }
}

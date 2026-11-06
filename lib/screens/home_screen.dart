import 'package:flutter/material.dart';

import '../app_state.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/art.dart';
import '../widgets/chrome.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.app;
    final c = state.colors;
    final featured = itemById('caramel-iced');
    final popular = popularIds.map(itemById).toList();
    final query = state.search.trim().toLowerCase();
    final hits = query.isEmpty
        ? const <MenuItem>[]
        : catalog
            .where((e) =>
                e.name.toLowerCase().contains(query) ||
                e.blurb.toLowerCase().contains(query))
            .take(4)
            .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 18),
      children: [
        Row(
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
                border: Border.all(color: c.accent.withValues(alpha: 0.5)),
              ),
              child: Text(
                firstName(state.name).substring(0, 1).toUpperCase(),
                style: AureliaType.display(c.accent, 20),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(greetingForNow(), style: AureliaType.sans(c.muted, 12)),
                  Text(state.name, style: AureliaType.display(c.text, 19)),
                ],
              ),
            ),
            Stack(
              clipBehavior: Clip.none,
              children: [
                CircleButton(
                  icon: Icons.notifications_none_rounded,
                  semanticLabel: 'Notices',
                  onTap: () =>
                      toast(context, 'Brew of the day is the Caramel Cloud.'),
                ),
                Positioned(
                  right: 10,
                  top: 10,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration:
                        BoxDecoration(color: c.accent, shape: BoxShape.circle),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 18),
        _SearchField(
          initial: state.search,
          onSubmit: () => state.setTab(1),
        ),
        if (hits.isNotEmpty) ...[
          const SizedBox(height: 10),
          for (final item in hits)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Surface(
                radius: 16,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                onTap: () =>
                    Navigator.pushNamed(context, '/customise', arguments: item),
                child: Row(
                  children: [
                    DrinkArt(kind: item.kind, size: 36),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(item.name,
                          style: AureliaType.sans(c.text, 14,
                              weight: FontWeight.w700)),
                    ),
                    Text(inr(item.price),
                        style: AureliaType.sans(c.accent, 14,
                            weight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
        ],
        const SizedBox(height: 18),
        Surface(
          radius: 26,
          padding: const EdgeInsets.fromLTRB(20, 18, 8, 18),
          color: c.dark
              ? c.accent.withValues(alpha: 0.16)
              : const Color(0xFFFFF1E4),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('BREW OF THE DAY',
                        style: AureliaType.eyebrow(c.accent)),
                    const SizedBox(height: 8),
                    Text('Caramel Cloud\nIced Latte',
                        style: AureliaType.display(c.text, 23, height: 1.12)),
                    const SizedBox(height: 10),
                    Text(inr(featured.price),
                        style: AureliaType.sans(c.text, 20,
                            weight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Material(
                        color: c.accent,
                        borderRadius: BorderRadius.circular(99),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(99),
                          onTap: () => Navigator.pushNamed(
                              context, '/customise',
                              arguments: featured),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            child: Text(
                              'Order now',
                              style: AureliaType.sans(c.onAccent, 14,
                                  weight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const DrinkArt(kind: ItemKind.iced, size: 130),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 92,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (_, i) {
              final cat = categories[i];
              final kind = switch (cat) {
                'Hot' => ItemKind.milk,
                'Iced' => ItemKind.iced,
                'Cold brew' => ItemKind.cold,
                'Bakes' => ItemKind.bake,
                _ => ItemKind.beans,
              };
              return InkWell(
                onTap: () => state.openCategory(cat),
                borderRadius: BorderRadius.circular(40),
                child: Column(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: c.surface,
                        border: Border.all(color: c.line),
                      ),
                      child: DrinkArt(kind: kind, size: 36),
                    ),
                    const SizedBox(height: 6),
                    Text(cat,
                        style: AureliaType.sans(c.text, 12,
                            weight: FontWeight.w700)),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Text('Popular near you', style: AureliaType.display(c.text, 21)),
            const Spacer(),
            TextButton(
              onPressed: () => state.openCategory('Hot'),
              child: Text('See all',
                  style:
                      AureliaType.sans(c.accent, 14, weight: FontWeight.w700)),
            ),
          ],
        ),
        SizedBox(
          height: 196,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: popular.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) {
              final item = popular[i];
              return SizedBox(
                width: 148,
                child: Surface(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child:
                            Center(child: DrinkArt(kind: item.kind, size: 78)),
                      ),
                      Text(item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AureliaType.sans(c.text, 15,
                              weight: FontWeight.w700)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(inr(item.price),
                              style: AureliaType.sans(c.accent, 16,
                                  weight: FontWeight.w700)),
                          const Spacer(),
                          _Plus(
                              onTap: () => Navigator.pushNamed(
                                  context, '/customise',
                                  arguments: item)),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _SearchField extends StatefulWidget {
  const _SearchField({required this.initial, required this.onSubmit});
  final String initial;
  final VoidCallback onSubmit;

  @override
  State<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<_SearchField> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.line),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: c.muted, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _controller,
              onChanged: context.app.setSearch,
              onSubmitted: (_) => widget.onSubmit(),
              style: AureliaType.sans(c.text, 15),
              cursorColor: c.accent,
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: 'Search coffee, bakes, beans',
                hintStyle: AureliaType.sans(c.muted, 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Plus extends StatelessWidget {
  const _Plus({required this.onTap});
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
          child: Icon(Icons.add, color: c.onAccent, size: 18),
        ),
      ),
    );
  }
}

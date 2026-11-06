import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../theme.dart';
import '../widgets/chrome.dart';
import '../widgets/mark.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.app;
    final c = state.colors;
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      children: [
        Text('Profile', style: AureliaType.display(c.text, 32)),
        const SizedBox(height: 18),
        Row(
          children: [
            Container(
              width: 64,
              height: 64,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: c.dark
                    ? const Color(0xFF7A2D0C)
                    : c.accent.withValues(alpha: 0.16),
                border: Border.all(color: c.accent.withValues(alpha: 0.45)),
              ),
              child: Text(
                firstName(state.name).substring(0, 1).toUpperCase(),
                style: AureliaType.display(c.accent, 28),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(state.name, style: AureliaType.display(c.text, 22)),
                  Text(state.email, style: AureliaType.sans(c.muted, 13)),
                  const SizedBox(height: 2),
                  Text('Aurelia Gold · ${state.points} pts',
                      style: AureliaType.sans(c.accent, 12,
                          weight: FontWeight.w700)),
                ],
              ),
            ),
            CircleButton(
              icon: Icons.edit_outlined,
              semanticLabel: 'Edit profile',
              onTap: () => _edit(context),
            ),
          ],
        ),
        const SizedBox(height: 26),
        Text('Appearance', style: AureliaType.display(c.text, 19)),
        const SizedBox(height: 6),
        Text(
          'Three plates from the Aurelia mark. The whole shop follows the one you pick.',
          style: AureliaType.sans(c.muted, 13, height: 1.4),
        ),
        const SizedBox(height: 12),
        for (final theme in AureliaColors.all) ...[
          ThemePlate(
            colors: theme,
            selected: state.themeId == theme.id,
            onTap: () {
              HapticFeedback.selectionClick();
              state.setTheme(theme.id);
            },
          ),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 8),
        Surface(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('HOME CAFÉ', style: AureliaType.eyebrow(c.accent)),
              const SizedBox(height: 6),
              Text(state.store.name,
                  style: AureliaType.sans(c.text, 16, weight: FontWeight.w700)),
              Text(state.address, style: AureliaType.sans(c.muted, 13)),
              Text(state.landmark, style: AureliaType.sans(c.muted, 13)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        TextButton(
          onPressed: state.signOut,
          child: Text('Sign out',
              style: AureliaType.sans(c.accent, 15, weight: FontWeight.w700)),
        ),
      ],
    );
  }

  Future<void> _edit(BuildContext context) async {
    final state = context.app;
    final c = state.colors;
    final name = TextEditingController(text: state.name);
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
              filled: true,
              fillColor: c.field,
              hintStyle: AureliaType.sans(c.muted, 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: c.line),
              ),
            );
        return Padding(
          padding: EdgeInsets.fromLTRB(
              24, 18, 24, 18 + MediaQuery.of(ctx).viewInsets.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Edit profile', style: AureliaType.display(c.text, 26)),
              const SizedBox(height: 12),
              TextField(
                  controller: name,
                  style: AureliaType.sans(c.text, 15),
                  decoration: deco('Name')),
              const SizedBox(height: 10),
              TextField(
                  controller: address,
                  style: AureliaType.sans(c.text, 15),
                  decoration: deco('Address')),
              const SizedBox(height: 10),
              TextField(
                  controller: note,
                  style: AureliaType.sans(c.text, 15),
                  decoration: deco('Notes')),
              const SizedBox(height: 14),
              PrimaryButton(
                label: 'Save',
                onPressed: () {
                  state.updateProfile(
                    nextName: name.text,
                    nextAddress: address.text,
                    nextLandmark: note.text,
                  );
                  Navigator.pop(ctx);
                },
              ),
            ],
          ),
        );
      },
    );
    name.dispose();
    address.dispose();
    note.dispose();
  }
}

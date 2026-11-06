import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../theme.dart';
import '../widgets/art.dart';
import '../widgets/chrome.dart';
import '../widgets/mark.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.app;
    return AureliaBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const AureliaMark(size: 44),
                    const Spacer(),
                    for (final theme in AureliaColors.all) ...[
                      _ThemeDot(
                        colors: theme,
                        selected: state.themeId == theme.id,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          state.setTheme(theme.id);
                        },
                      ),
                      const SizedBox(width: 8),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                const Expanded(child: WelcomeScene()),
                Text('SMALL-BATCH ROASTERS',
                    style: AureliaType.eyebrow(c.accent)),
                const SizedBox(height: 10),
                Text('Slow coffee,', style: AureliaType.display(c.text, 42)),
                Text(
                  'fast delivery.',
                  style: AureliaType.display(
                    c.accent,
                    42,
                    weight: FontWeight.w500,
                    style: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Single-origin beans, brewed to order and brought to you hot.',
                  style: AureliaType.sans(c.muted, 15, height: 1.5),
                ),
                const SizedBox(height: 22),
                PrimaryButton(
                  label: 'Get started',
                  onPressed: () => state.enter(),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: TextButton(
                    onPressed: () => _account(context),
                    child: Text(
                      'I already have an account',
                      style:
                          AureliaType.sans(c.text, 15, weight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _account(BuildContext context) async {
    final state = context.app;
    final name = TextEditingController(text: state.name);
    final email = TextEditingController(text: state.email);
    final c = state.colors;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: c.sheet,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
              24, 16, 24, 24 + MediaQuery.of(ctx).viewInsets.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: c.muted.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text('Welcome back', style: AureliaType.display(c.text, 28)),
              const SizedBox(height: 6),
              Text(
                'Pick up where the last cup left off.',
                style: AureliaType.sans(c.muted, 14),
              ),
              const SizedBox(height: 18),
              _field(ctx, name, 'Name'),
              const SizedBox(height: 10),
              _field(ctx, email, 'Email', type: TextInputType.emailAddress),
              const SizedBox(height: 18),
              PrimaryButton(
                label: 'Continue',
                onPressed: () => Navigator.pop(ctx, true),
              ),
            ],
          ),
        );
      },
    );
    if (ok == true && context.mounted) {
      state.enter(nextName: name.text, nextEmail: email.text);
    }
    name.dispose();
    email.dispose();
  }

  Widget _field(
    BuildContext context,
    TextEditingController controller,
    String hint, {
    TextInputType type = TextInputType.name,
  }) {
    final c = context.colors;
    return TextField(
      controller: controller,
      keyboardType: type,
      style: AureliaType.sans(c.text, 15, weight: FontWeight.w600),
      cursorColor: c.accent,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AureliaType.sans(c.muted, 15),
        filled: true,
        fillColor: c.field,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: c.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: c.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: c.accent, width: 1.4),
        ),
      ),
    );
  }
}

class _ThemeDot extends StatelessWidget {
  const _ThemeDot(
      {required this.colors, required this.selected, required this.onTap});

  final AureliaColors colors;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: selected ? 28 : 22,
        height: selected ? 28 : 22,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(colors: [colors.bgTop, colors.bgBottom]),
          border: Border.all(
            color: selected ? context.colors.text : context.colors.line,
            width: selected ? 2 : 1,
          ),
        ),
      ),
    );
  }
}

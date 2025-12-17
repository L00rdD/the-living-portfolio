import 'package:flutter/material.dart';

import '../../themes/futuristic_dark/tokens.dart';
import '../../themes/theme_effects.dart';

class ThemePreviewPage extends StatelessWidget {
  const ThemePreviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final text = theme.textTheme;
    final effects = theme.extension<ThemeEffects>()!;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Theme Preview'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(FuturisticDarkTokens.lg),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // ───────────────── Header ─────────────────
                Text(
                  'Living Futurism',
                  style: text.displayLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: FuturisticDarkTokens.sm),
                Text(
                  'Futuristic Dark Theme · Visual Sandbox',
                  style: text.bodyLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: FuturisticDarkTokens.xl),

                // ───────────── Typography ─────────────
                _SectionTitle('Typography', text),
                _GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Display Large', style: text.displayLarge),
                      const SizedBox(height: 8),
                      Text('Headline Large', style: text.headlineLarge),
                      const SizedBox(height: 8),
                      Text(
                        'Body text example — clean, readable, and modern.',
                        style: text.bodyLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Secondary text example',
                        style: text.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: FuturisticDarkTokens.xl),

                // ───────────── Cards ─────────────
                _SectionTitle('Cards & Surfaces', text),
                _GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Emotional Highlight', style: text.titleMedium),
                      const SizedBox(height: 8),
                      Text(
                        'This surface uses glass + neon pink edge glow '
                        'to match the futuristic moodboard.',
                        style: text.bodyMedium,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: FuturisticDarkTokens.xl),

                // ───────────── Buttons ─────────────
                _SectionTitle('Buttons', text),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: FuturisticDarkTokens.sm,
                  runSpacing: FuturisticDarkTokens.sm,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text('Primary'),
                    ),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text('Secondary'),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Text'),
                    ),
                  ],
                ),

                const SizedBox(height: FuturisticDarkTokens.xl),

                // ───────────── Accents ─────────────
                _SectionTitle('Accents', text),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _ColorSwatch(label: 'Primary', color: colors.primary),
                    const SizedBox(width: FuturisticDarkTokens.sm),
                    _ColorSwatch(label: 'Secondary', color: colors.secondary),
                    const SizedBox(width: FuturisticDarkTokens.sm),
                    _ColorSwatch(label: 'Emotional', color: colors.tertiary),
                    const SizedBox(width: FuturisticDarkTokens.sm),
                    _ColorSwatch(label: 'Error', color: colors.error),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────────── Components ─────────────────

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch({
    required this.color,
    required this.label,
  });

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: textTheme.labelSmall),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, this.textTheme);

  final String title;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: FuturisticDarkTokens.sm),
      child: Text(title, style: textTheme.headlineLarge),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = FuturisticDarkTokens.radiusLg;

    return Container(
      // 🔴 OUTER container = glow uniquement
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          const BoxShadow(
            color: Color(0xFFFF5C8A),
            blurRadius: 10,
            spreadRadius: 5,
            blurStyle: BlurStyle.outer,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(FuturisticDarkTokens.md),
        child: child,
      ),
    );
  }
}

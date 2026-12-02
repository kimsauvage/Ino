import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

import '../theme/app_theme.dart';

/// Appearance: theme mode (light/dark/system) + accent color choice.
class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({
    super.key,
    required this.themeMode,
    required this.accentColor,
    required this.onAccentChanged,
  });

  /// Shared theme mode (also drives MaterialApp).
  final ValueNotifier<ThemeMode> themeMode;

  /// Current accent color.
  final ValueNotifier<Color> accentColor;

  final ValueChanged<Color> onAccentChanged;

  /// One accent only: the house amber, or plain ink for a fully
  /// monochrome look. No rainbow of accent colours.
  static List<({Color color, String name})> _accentOptions(bool isDark) =>
      <({Color color, String name})>[
        (color: DesignTokens.accent, name: 'Amber'),
        (
          color: isDark ? DesignTokens.inkDark : DesignTokens.ink,
          name: 'Ink'
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Appearance', style: theme.textTheme.titleLarge),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Text('Theme', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeMode,
            builder: (context, mode, _) {
              return SegmentedButton<ThemeMode>(
                segments: const <ButtonSegment<ThemeMode>>[
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.light,
                    label: Text('Light'),
                    icon: AppIcon(AppIconKind.sun),
                  ),
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.dark,
                    label: Text('Dark'),
                    icon: AppIcon(AppIconKind.moon),
                  ),
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.system,
                    label: Text('System'),
                    icon: AppIcon(AppIconKind.phone),
                  ),
                ],
                selected: <ThemeMode>{mode},
                onSelectionChanged: (selected) {
                  themeMode.value = selected.first;
                },
              );
            },
          ),
          const SizedBox(height: 24),
          Text('Accent color', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            'One accent only. Amber is the house accent; Ink keeps everything monochrome.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          ValueListenableBuilder<Color>(
            valueListenable: accentColor,
            builder: (context, accent, _) {
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _accentOptions(isDark).map((option) {
                  final selected = option.color == accent;
                  return GestureDetector(
                    onTap: () => onAccentChanged(option.color),
                    child: Column(
                      children: <Widget>[
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: option.color,
                            shape: BoxShape.circle,
                            border: selected
                                ? Border.all(
                                    color: theme.colorScheme.onSurface,
                                    width: 2,
                                  )
                                : Border.all(
                                    color: theme.dividerColor,
                                  ),
                          ),
                          child: selected
                              ? const AppIcon(AppIconKind.check,
                                  color: DesignTokens.onAccent,
                                )
                              : null,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          option.name,
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 24),
          Text('Preview', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const Text(
                    'This is how buttons and highlights look with your '
                    'accent color.',
                  ),
                  const SizedBox(height: 12),
                  ValueListenableBuilder<Color>(
                    valueListenable: accentColor,
                    builder: (context, accent, _) {
                      return ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: DesignTokens.onAccent,
                        ),
                        child: const Text('Sample button'),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

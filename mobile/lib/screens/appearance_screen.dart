import 'package:flutter/material.dart';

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

  static const List<({Color color, String name})> _accents =
      <({Color color, String name})>[
    (color: AppColors.amber, name: 'Amber'),
    (color: Color(0xFF2BB3A3), name: 'Teal'),
    (color: Color(0xFF7C6CF0), name: 'Violet'),
    (color: Color(0xFFE56B8C), name: 'Rose'),
    (color: Color(0xFF4A90D9), name: 'Blue'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
                    icon: Icon(Icons.light_mode_outlined),
                  ),
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.dark,
                    label: Text('Dark'),
                    icon: Icon(Icons.dark_mode_outlined),
                  ),
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.system,
                    label: Text('System'),
                    icon: Icon(Icons.phone_android_outlined),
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
            'Applied to buttons, highlights and the selected tab.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          ValueListenableBuilder<Color>(
            valueListenable: accentColor,
            builder: (context, accent, _) {
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _accents.map((option) {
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
                                    width: 3,
                                  )
                                : null,
                            boxShadow: selected
                                ? <BoxShadow>[
                                    BoxShadow(
                                      color: option.color.withOpacity(0.4),
                                      blurRadius: 12,
                                      spreadRadius: 2,
                                    ),
                                  ]
                                : null,
                          ),
                          child: selected
                              ? const Icon(
                                  Icons.check,
                                  color: Colors.white,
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
                          foregroundColor: Colors.white,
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

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/app_icons.dart';

/// Tools & integrations the agent can use (mock toggles).
class ToolsScreen extends StatefulWidget {
  const ToolsScreen({super.key});

  @override
  State<ToolsScreen> createState() => _ToolsScreenState();
}

class _Tool {
  _Tool({
    required this.icon,
    required this.name,
    required this.description,
    required this.enabled,
  });

  final AppIconKind icon;
  final String name;
  final String description;
  bool enabled;
}

class _ToolsScreenState extends State<ToolsScreen> {
  final List<_Tool> _tools = <_Tool>[
    _Tool(
      icon: AppIconKind.globe,
      name: 'Web search',
      description: 'Let Ino search the web for fresh answers.',
      enabled: true,
    ),
    _Tool(
      icon: AppIconKind.folder,
      name: 'File reader',
      description: 'Read PDFs, docs and images you attach.',
      enabled: true,
    ),
    _Tool(
      icon: AppIconKind.calendar,
      name: 'Calendar',
      description: 'Check your schedule and plan around it.',
      enabled: false,
    ),
    _Tool(
      icon: AppIconKind.cloud,
      name: 'Weather',
      description: 'Current weather and forecasts for your trips.',
      enabled: true,
    ),
    _Tool(
      icon: AppIconKind.code,
      name: 'Code runner',
      description: 'Run and explain code snippets.',
      enabled: false,
    ),
    _Tool(
      icon: AppIconKind.image,
      name: 'Image generation',
      description: 'Create images from your descriptions.',
      enabled: false,
    ),
    _Tool(
      icon: AppIconKind.table,
      name: 'Calculator',
      description: 'Math, conversions and estimates.',
      enabled: true,
    ),
    _Tool(
      icon: AppIconKind.mail,
      name: 'Email drafts',
      description: 'Draft and polish emails in your tone.',
      enabled: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Tools', style: theme.textTheme.titleLarge),
      ),
      body: ListView(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Text(
              'Turn tools on or off. Ino only uses the tools you enable.',
              style: theme.textTheme.bodySmall,
            ),
          ),
          ..._tools.map((tool) {
            return SwitchListTile(
              secondary: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
                ),
                child: AppIcon(tool.icon, size: 26, color: theme.colorScheme.primary),
              ),
              title: Text(tool.name),
              subtitle: Text(tool.description),
              value: tool.enabled,
              onChanged: (value) => setState(() => tool.enabled = value),
            );
          }),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Tool settings are stored on this device only in this template.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

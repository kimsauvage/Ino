import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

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

  final IconData icon;
  final String name;
  final String description;
  bool enabled;
}

class _ToolsScreenState extends State<ToolsScreen> {
  final List<_Tool> _tools = <_Tool>[
    _Tool(
      icon: Icons.public_outlined,
      name: 'Web search',
      description: 'Let Ino search the web for fresh answers.',
      enabled: true,
    ),
    _Tool(
      icon: Icons.folder_outlined,
      name: 'File reader',
      description: 'Read PDFs, docs and images you attach.',
      enabled: true,
    ),
    _Tool(
      icon: Icons.calendar_month_outlined,
      name: 'Calendar',
      description: 'Check your schedule and plan around it.',
      enabled: false,
    ),
    _Tool(
      icon: Icons.cloud_outlined,
      name: 'Weather',
      description: 'Current weather and forecasts for your trips.',
      enabled: true,
    ),
    _Tool(
      icon: Icons.code_outlined,
      name: 'Code runner',
      description: 'Run and explain code snippets.',
      enabled: false,
    ),
    _Tool(
      icon: Icons.image_outlined,
      name: 'Image generation',
      description: 'Create images from your descriptions.',
      enabled: false,
    ),
    _Tool(
      icon: Icons.calculate_outlined,
      name: 'Calculator',
      description: 'Math, conversions and estimates.',
      enabled: true,
    ),
    _Tool(
      icon: Icons.mail_outline,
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
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Text(
              'Turn tools on or off. Ino only uses the tools you enable.',
              style: theme.textTheme.bodySmall,
            ),
          ),
          ..._tools.map((tool) {
            return SwitchListTile(
              secondary: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(tool.icon, color: theme.colorScheme.primary),
              ),
              title: Text(tool.name),
              subtitle: Text(tool.description),
              value: tool.enabled,
              onChanged: (value) => setState(() => tool.enabled = value),
            );
          }),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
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

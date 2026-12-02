import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Settings: theme, language, voice, notifications, about, clear history.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.themeMode,
    required this.onClearHistory,
  });

  /// Shared theme mode (also drives MaterialApp).
  final ValueNotifier<ThemeMode> themeMode;

  /// Called after the user confirms clearing the chat history.
  final VoidCallback onClearHistory;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _language = 'English';
  String _voice = 'Aria (default)';
  bool _notifications = true;

  static const List<String> _languages = <String>[
    'English',
    'Français',
    'Español',
  ];

  static const List<String> _voices = <String>[
    'Aria (default)',
    'Noah',
    'Luna',
  ];

  Future<void> _pickFromList({
    required String title,
    required List<String> options,
    required String current,
    required ValueChanged<String> onSelected,
  }) async {
    final selected = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: options.map((option) {
              return RadioListTile<String>(
                title: Text(option),
                value: option,
                groupValue: current,
                onChanged: (value) => Navigator.of(context).pop(value),
              );
            }).toList(),
          ),
        );
      },
    );
    if (selected != null) onSelected(selected);
  }

  Future<void> _confirmClearHistory() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Clear history?'),
          content: const Text(
            'This deletes all conversations on this device. '
            'This cannot be undone.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.danger,
              ),
              child: const Text('Clear'),
            ),
          ],
        );
      },
    );
    if (confirmed == true) {
      widget.onClearHistory();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('History cleared.')),
      );
    }
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Settings', style: theme.textTheme.titleLarge),
      ),
      body: ListView(
        children: <Widget>[
          _sectionTitle(context, 'Appearance'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ValueListenableBuilder<ThemeMode>(
              valueListenable: widget.themeMode,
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
                    widget.themeMode.value = selected.first;
                  },
                );
              },
            ),
          ),
          _sectionTitle(context, 'Language & voice'),
          ListTile(
            leading: const Icon(Icons.language_outlined),
            title: const Text('Language'),
            subtitle: Text(_language),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _pickFromList(
              title: 'Language',
              options: _languages,
              current: _language,
              onSelected: (value) => setState(() => _language = value),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.record_voice_over_outlined),
            title: const Text('Voice'),
            subtitle: Text(_voice),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _pickFromList(
              title: 'Voice',
              options: _voices,
              current: _voice,
              onSelected: (value) => setState(() => _voice = value),
            ),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.notifications_outlined),
            title: const Text('Notifications'),
            value: _notifications,
            onChanged: (value) => setState(() => _notifications = value),
          ),
          _sectionTitle(context, 'About'),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About Ino'),
            subtitle: const Text('Version 1.0.0 — UI template'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Ino',
                applicationVersion: '1.0.0 (template)',
                applicationLegalese:
                    'AI agent app template. No backend connected yet.',
              );
            },
          ),
          _sectionTitle(context, 'Data'),
          ListTile(
            leading: const Icon(
              Icons.delete_outline,
              color: AppColors.danger,
            ),
            title: const Text(
              'Clear history',
              style: TextStyle(color: AppColors.danger),
            ),
            subtitle: const Text('Delete all conversations on this device'),
            onTap: _confirmClearHistory,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

import '../theme/app_theme.dart';
import '../widgets/agent_avatar.dart';
import '../widgets/app_icons.dart';

/// Settings hub: links to every screen of the app.
///
/// Account, appearance, language, voice, notifications, memory, tools,
/// subscription, help, about, data and sign out.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.onClearHistory,
    required this.onSignOut,
    required this.onOpenProfile,
    required this.onOpenAppearance,
    required this.onOpenLanguage,
    required this.onOpenNotifications,
    required this.onOpenMemory,
    required this.onOpenTools,
    required this.onOpenSubscription,
    required this.onOpenHelp,
    required this.onOpenAbout,
  });

  /// Called after the user confirms clearing the chat history.
  final VoidCallback onClearHistory;

  /// Called after the user confirms signing out.
  final VoidCallback onSignOut;

  final VoidCallback onOpenProfile;
  final VoidCallback onOpenAppearance;

  /// Opens the language picker with the current language.
  final void Function(String current, ValueChanged<String> onSelected)
      onOpenLanguage;

  final VoidCallback onOpenNotifications;
  final VoidCallback onOpenMemory;
  final VoidCallback onOpenTools;
  final VoidCallback onOpenSubscription;
  final VoidCallback onOpenHelp;
  final VoidCallback onOpenAbout;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _language = 'English';
  String _voice = 'Aria (default)';

  static const List<String> _voices = <String>[
    'Aria (default)',
    'Noah',
    'Luna',
  ];

  Future<void> _pickVoice() async {
    final selected = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Voice'),
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: _voices.map((option) {
              return RadioListTile<String>(
                title: Text(option),
                value: option,
                groupValue: _voice,
                onChanged: (value) => Navigator.of(context).pop(value),
              );
            }).toList(),
          ),
        );
      },
    );
    if (selected != null) setState(() => _voice = selected);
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
                foregroundColor: DesignTokens.error,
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

  Future<void> _confirmSignOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Sign out?'),
          content: const Text('You will need to sign in again to use Ino.'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(
                foregroundColor: DesignTokens.error,
              ),
              child: const Text('Sign out'),
            ),
          ],
        );
      },
    );
    if (confirmed == true) widget.onSignOut();
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 8),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
      ),
    );
  }

  Widget _navTile({
    required AppIconKind icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return ListTile(
      leading: AppIcon(icon, color: iconColor),
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle),
      trailing: const AppIcon(AppIconKind.chevronRight, size: 22),
      onTap: onTap,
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
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Row(
              children: <Widget>[
                const AgentAvatar(size: 56),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Ino', style: theme.textTheme.titleMedium),
                      Text(
                        'Free plan · v1.0.0',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _sectionTitle(context, 'Account'),
          _navTile(
            icon: AppIconKind.user,
            title: 'Profile',
            subtitle: 'Name, email, stats, sign out',
            onTap: widget.onOpenProfile,
          ),
          _navTile(
            icon: AppIconKind.star,
            title: 'Subscription',
            subtitle: 'Free plan — upgrade to Pro',
            onTap: widget.onOpenSubscription,
          ),
          _sectionTitle(context, 'Preferences'),
          _navTile(
            icon: AppIconKind.palette,
            title: 'Appearance',
            subtitle: 'Theme and accent color',
            onTap: widget.onOpenAppearance,
          ),
          _navTile(
            icon: AppIconKind.globe,
            title: 'Language',
            subtitle: _language,
            onTap: () => widget.onOpenLanguage(
              _language,
              (value) => setState(() => _language = value),
            ),
          ),
          _navTile(
            icon: AppIconKind.waveform,
            title: 'Voice',
            subtitle: _voice,
            onTap: _pickVoice,
          ),
          _navTile(
            icon: AppIconKind.bell,
            title: 'Notifications',
            subtitle: '2 unread',
            onTap: widget.onOpenNotifications,
          ),
          _sectionTitle(context, 'Agent'),
          _navTile(
            icon: AppIconKind.brain,
            title: 'Memory',
            subtitle: 'What Ino remembers about you',
            onTap: widget.onOpenMemory,
          ),
          _navTile(
            icon: AppIconKind.wrench,
            title: 'Tools',
            subtitle: 'Web search, files, calendar…',
            onTap: widget.onOpenTools,
          ),
          _sectionTitle(context, 'Support'),
          _navTile(
            icon: AppIconKind.help,
            title: 'Help & support',
            subtitle: 'FAQ and contact',
            onTap: widget.onOpenHelp,
          ),
          _navTile(
            icon: AppIconKind.info,
            title: 'About Ino',
            subtitle: 'Version 1.0.0 — UI template',
            onTap: widget.onOpenAbout,
          ),
          _sectionTitle(context, 'Data'),
          ListTile(
            leading: const AppIcon(AppIconKind.trash,
              color: DesignTokens.error,
            ),
            title: const Text(
              'Clear history',
              style: TextStyle(color: DesignTokens.error),
            ),
            subtitle: const Text('Delete all conversations on this device'),
            onTap: _confirmClearHistory,
          ),
          ListTile(
            leading: const AppIcon(AppIconKind.logout,
              color: DesignTokens.error,
            ),
            title: const Text(
              'Sign out',
              style: TextStyle(color: DesignTokens.error),
            ),
            onTap: _confirmSignOut,
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

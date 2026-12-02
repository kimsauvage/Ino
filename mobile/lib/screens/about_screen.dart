import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

import '../widgets/agent_avatar.dart';

/// About: app version, about text, legal links.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  void _showPlaceholderDialog(BuildContext context, String title) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(
            '$title will be published with the first release. '
            'This template ships with placeholder text only.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('About', style: theme.textTheme.titleLarge),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Center(
            child: Column(
              children: <Widget>[
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(
                    'assets/icon/app_icon.png',
                    width: 88,
                    height: 88,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const AgentAvatar(size: 88),
                  ),
                ),
                const SizedBox(height: 16),
                Text('Ino', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text(
                  'Version 1.0.0 (template) · Build 1',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Ino is your AI agent: chat, plan, write and create in one '
                'place. This build is a UI template — the chat runs on a '
                'local mock agent and no account is required yet.',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const AppIcon(AppIconKind.file),
            title: const Text('Terms of Service'),
            trailing: const AppIcon(AppIconKind.chevronRight),
            onTap: () => _showPlaceholderDialog(context, 'Terms of Service'),
          ),
          ListTile(
            leading: const AppIcon(AppIconKind.shield),
            title: const Text('Privacy Policy'),
            trailing: const AppIcon(AppIconKind.chevronRight),
            onTap: () => _showPlaceholderDialog(context, 'Privacy Policy'),
          ),
          ListTile(
            leading: const AppIcon(AppIconKind.code),
            title: const Text('Open source licenses'),
            trailing: const AppIcon(AppIconKind.chevronRight),
            onTap: () => showLicensePage(context: context),
          ),
          ListTile(
            leading: const AppIcon(AppIconKind.star),
            title: const Text('Rate Ino'),
            trailing: const AppIcon(AppIconKind.chevronRight),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Store listing is not published yet.'),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            'Made with Flutter — one codebase for Android and iOS.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

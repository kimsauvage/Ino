import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

import '../models/conversation.dart';
import '../theme/app_theme.dart';
import '../widgets/agent_avatar.dart';

/// User profile: avatar, name, email, usage stats, edit profile, sign out.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.conversations,
    required this.onSignOut,
    required this.onOpenSubscription,
  });

  final List<Conversation> conversations;
  final VoidCallback onSignOut;
  final VoidCallback onOpenSubscription;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _name = 'Amine Chagra';
  String _email = 'amine.son.chagra@gmail.com';

  int get _messageCount => widget.conversations.fold<int>(
        0,
        (sum, c) => sum + c.messages.length,
      );

  Future<void> _editProfile() async {
    final nameController = TextEditingController(text: _name);
    final emailController = TextEditingController(text: _email);
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit profile'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
    if (saved == true) {
      setState(() {
        _name = nameController.text.trim().isEmpty
            ? _name
            : nameController.text.trim();
        _email = emailController.text.trim().isEmpty
            ? _email
            : emailController.text.trim();
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile saved (on this device only).')),
      );
    }
  }

  Future<void> _confirmSignOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Sign out?'),
          content: const Text(
            'You will need to sign in again to use Ino.',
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
              child: const Text('Sign out'),
            ),
          ],
        );
      },
    );
    if (confirmed == true) widget.onSignOut();
  }

  Widget _statCard(
    BuildContext context, {
    required String value,
    required String label,
  }) {
    final theme = Theme.of(context);
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(
            children: <Widget>[
              Text(value, style: theme.textTheme.titleLarge),
              const SizedBox(height: 4),
              Text(label, style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Profile', style: theme.textTheme.titleLarge),
        actions: <Widget>[
          IconButton(
            icon: const AppIcon(AppIconKind.edit),
            tooltip: 'Edit profile',
            onPressed: _editProfile,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          Center(
            child: Column(
              children: <Widget>[
                CircleAvatar(
                  radius: 44,
                  backgroundColor: DesignTokens.ink,
                  foregroundColor: DesignTokens.accent,
                  child: Text(
                    _name.isNotEmpty ? _name[0].toUpperCase() : 'A',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(_name, style: theme.textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(_email, style: theme.textTheme.bodySmall),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(DesignTokens.radiusInput),
                  ),
                  child: Text(
                    'Free plan',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: <Widget>[
              _statCard(
                context,
                value: '${widget.conversations.length}',
                label: 'Chats',
              ),
              const SizedBox(width: 12),
              _statCard(context, value: '$_messageCount', label: 'Messages'),
              const SizedBox(width: 12),
              _statCard(context, value: '3', label: 'Files'),
            ],
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: <Widget>[
                  const AgentAvatar(size: 48),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text('Your agent', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 2),
                        Text(
                          'Ino — online and ready to help.',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: DesignTokens.success,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const AppIcon(AppIconKind.star),
            title: const Text('Subscription'),
            subtitle: const Text('Free plan — upgrade to Pro'),
            trailing: const AppIcon(AppIconKind.chevronRight),
            onTap: widget.onOpenSubscription,
          ),
          ListTile(
            leading: const AppIcon(AppIconKind.edit),
            title: const Text('Edit profile'),
            onTap: _editProfile,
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
        ],
      ),
    );
  }
}

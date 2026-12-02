import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

import '../theme/app_theme.dart';

/// Notifications list (mock).
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationItem {
  _NotificationItem({
    required this.icon,
    required this.title,
    required this.body,
    required this.time,
    required this.unread,
  });

  final AppIconKind icon;
  final String title;
  final String body;
  final String time;
  bool unread;
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<_NotificationItem> _items = <_NotificationItem>[
    _NotificationItem(
      icon: AppIconKind.chat,
      title: 'Your Lisbon plan is ready',
      body: 'Ino finished the 3-day itinerary you asked for.',
      time: '12 min ago',
      unread: true,
    ),
    _NotificationItem(
      icon: AppIconKind.star,
      title: 'Try Ino Pro free for 7 days',
      body: 'Priority answers, unlimited files and long-term memory.',
      time: '1 h ago',
      unread: true,
    ),
    _NotificationItem(
      icon: AppIconKind.mic,
      title: 'Voice mode is here',
      body: 'Talk to Ino hands-free — try it from any chat.',
      time: '3 h ago',
      unread: false,
    ),
    _NotificationItem(
      icon: AppIconKind.lightbulb,
      title: 'Prompt of the day',
      body: '"Explain quantum computing like I am 12."',
      time: 'Yesterday',
      unread: false,
    ),
    _NotificationItem(
      icon: AppIconKind.refresh,
      title: 'Ino 1.0.0 is installed',
      body: 'Welcome to the first template build.',
      time: 'Yesterday',
      unread: false,
    ),
  ];

  bool get _hasUnread => _items.any((item) => item.unread);

  void _markAllRead() {
    setState(() {
      for (final item in _items) {
        item.unread = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications', style: theme.textTheme.titleLarge),
        actions: <Widget>[
          if (_hasUnread)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: _items.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    AppIcon(AppIconKind.bellOff,
                      size: 56,
                      color: theme.colorScheme.primary.withValues(alpha: 0.4),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No notifications',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              itemCount: _items.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                indent: 72,
                color: Theme.of(context).dividerColor.withValues(alpha: 0.4),
              ),
              itemBuilder: (context, index) {
                final item = _items[index];
                return ListTile(
                  leading: Stack(
                    children: <Widget>[
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
                        ),
                        child: AppIcon(
                          item.icon,
                          size: 26,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      if (item.unread)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: DesignTokens.accent,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: theme.scaffoldBackgroundColor,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  title: Text(
                    item.title,
                    style: item.unread
                        ? theme.textTheme.titleMedium
                        : theme.textTheme.bodyMedium,
                  ),
                  subtitle: Text(item.body),
                  trailing: Text(
                    item.time,
                    style: theme.textTheme.bodySmall,
                  ),
                  onTap: () {
                    if (item.unread) {
                      setState(() => item.unread = false);
                    }
                  },
                );
              },
            ),
    );
  }
}

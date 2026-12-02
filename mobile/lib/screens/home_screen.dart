import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

import '../models/conversation.dart';
import '../widgets/agent_avatar.dart';
import '../widgets/mascot.dart';
import '../widgets/conversation_tile.dart';

/// Home / conversations list: search, past chats, "New chat" button.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.conversations,
    required this.onOpenConversation,
    required this.onNewChat,
    required this.onOpenSearch,
    required this.onOpenFiles,
  });

  final List<Conversation> conversations;
  final void Function(Conversation conversation) onOpenConversation;
  final VoidCallback onNewChat;

  /// Opens the full-screen search.
  final VoidCallback onOpenSearch;

  /// Opens the files / attachments list.
  final VoidCallback onOpenFiles;

  /// Drawer destinations.
  final VoidCallback onOpenPrompts;
  final VoidCallback onOpenTools;
  final VoidCallback onOpenSettings;
  final VoidCallback onOpenProfile;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Conversation> get _filtered {
    if (_query.trim().isEmpty) return widget.conversations;
    final q = _query.toLowerCase();
    return widget.conversations
        .where((c) =>
            c.title.toLowerCase().contains(q) ||
            c.lastMessagePreview.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;

    return Scaffold(
      drawer: _AppDrawer(
        onNewChat: widget.onNewChat,
        onOpenSearch: widget.onOpenSearch,
        onOpenFiles: widget.onOpenFiles,
        onOpenPrompts: widget.onOpenPrompts,
        onOpenTools: widget.onOpenTools,
        onOpenSettings: widget.onOpenSettings,
        onOpenProfile: widget.onOpenProfile,
      ),
      appBar: AppBar(
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const AppIcon(AppIconKind.menu, size: 28),
              tooltip: 'Menu',
              onPressed: () => Scaffold.of(context).openDrawer(),
            );
          },
        ),
        title: Row(
          children: <Widget>[
            const AgentAvatar(size: 40),
            const SizedBox(width: 16),
            Text('Chats', style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
        actions: <Widget>[
          IconButton(
            icon: const AppIcon(AppIconKind.search, size: 28),
            tooltip: 'Search all chats',
            onPressed: widget.onOpenSearch,
          ),
          IconButton(
            icon: const AppIcon(AppIconKind.folder, size: 28),
            tooltip: 'Files',
            onPressed: widget.onOpenFiles,
          ),
          IconButton(
            icon: const AppIcon(AppIconKind.edit, size: 28),
            tooltip: 'New chat',
            onPressed: widget.onNewChat,
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              decoration: const InputDecoration(
                hintText: 'Search conversations',
                prefixIcon: AppIcon(AppIconKind.search),
              ),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? _EmptyState(onNewChat: widget.onNewChat)
                : ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (context, index) => Divider(
                      height: 1,
                      indent: 72,
                      color: Theme.of(context).dividerColor.withValues(alpha: 0.4),
                    ),
                    itemBuilder: (context, index) {
                      final conversation = filtered[index];
                      return ConversationTile(
                        conversation: conversation,
                        onTap: () =>
                            widget.onOpenConversation(conversation),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: widget.onNewChat,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        icon: const AppIcon(AppIconKind.plus),
        label: const Text('New chat'),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onNewChat});

  final VoidCallback onNewChat;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            AppIcon(AppIconKind.chat,
              size: 64,
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 16),
            Text(
              'No conversations yet',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Start your first chat with Ino.',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onNewChat,
              child: const Text('Start a chat'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Side menu, Muse-style: quiet list of destinations, mascot header,
/// version footer. Opened from the menu button in the app bar.
class _AppDrawer extends StatelessWidget {
  const _AppDrawer({
    required this.onNewChat,
    required this.onOpenSearch,
    required this.onOpenFiles,
    required this.onOpenPrompts,
    required this.onOpenTools,
    required this.onOpenSettings,
    required this.onOpenProfile,
  });

  final VoidCallback onNewChat;
  final VoidCallback onOpenSearch;
  final VoidCallback onOpenFiles;
  final VoidCallback onOpenPrompts;
  final VoidCallback onOpenTools;
  final VoidCallback onOpenSettings;
  final VoidCallback onOpenProfile;

  Widget _item(
    BuildContext context,
    AppIconKind icon,
    String label,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: AppIcon(icon, size: 24),
      title: Text(
        label,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 6,
      ),
      onTap: () {
        Navigator.of(context).pop();
        onTap();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Drawer(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Row(
                children: <Widget>[
                  const Mascot(
                    size: 52,
                    interactive: false,
                    tiltEnabled: false,
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Ino', style: theme.textTheme.titleMedium),
                      Text(
                        'Free plan · v1.0.0',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            const SizedBox(height: 8),
            _item(context, AppIconKind.plus, 'New chat', onNewChat),
            _item(context, AppIconKind.search, 'Search', onOpenSearch),
            _item(context, AppIconKind.folder, 'Files', onOpenFiles),
            _item(context, AppIconKind.spark, 'Prompts', onOpenPrompts),
            _item(context, AppIconKind.wrench, 'Tools', onOpenTools),
            const SizedBox(height: 8),
            const Divider(height: 1),
            const SizedBox(height: 8),
            _item(context, AppIconKind.user, 'Profile', onOpenProfile),
            _item(context, AppIconKind.settings, 'Settings', onOpenSettings),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Ino 1.0.0 — UI template',
                style: theme.textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

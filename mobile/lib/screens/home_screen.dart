import 'package:flutter/material.dart';

import '../models/conversation.dart';
import '../widgets/agent_avatar.dart';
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
      appBar: AppBar(
        title: Row(
          children: <Widget>[
            const AgentAvatar(size: 36),
            const SizedBox(width: 12),
            Text('Chats', style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Search all chats',
            onPressed: widget.onOpenSearch,
          ),
          IconButton(
            icon: const Icon(Icons.folder_outlined),
            tooltip: 'Files',
            onPressed: widget.onOpenFiles,
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'New chat',
            onPressed: widget.onNewChat,
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              decoration: const InputDecoration(
                hintText: 'Search conversations',
                prefixIcon: Icon(Icons.search),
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
                      color: Theme.of(context).dividerColor.withOpacity(0.4),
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
        icon: const Icon(Icons.add),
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
            Icon(
              Icons.chat_bubble_outline,
              size: 56,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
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

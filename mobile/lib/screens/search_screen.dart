import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

import '../models/conversation.dart';
import '../models/message.dart';
import '../widgets/conversation_tile.dart';

/// Full-screen search across conversations and their messages.
///
/// Live filtering of the mock conversations passed in; tapping a
/// result opens that conversation.
class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.conversations,
    required this.onOpenConversation,
  });

  final List<Conversation> conversations;
  final void Function(Conversation conversation) onOpenConversation;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Conversation> get _matchingConversations {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return <Conversation>[];
    return widget.conversations
        .where((c) =>
            c.title.toLowerCase().contains(q) ||
            c.messages.any((m) => m.text.toLowerCase().contains(q)))
        .toList();
  }

  List<({Conversation conversation, ChatMessage message})>
      get _matchingMessages {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return <({Conversation conversation, ChatMessage message})>[];
    final results = <({Conversation conversation, ChatMessage message})>[];
    for (final c in widget.conversations) {
      for (final m in c.messages) {
        if (m.text.toLowerCase().contains(q)) {
          results.add((conversation: c, message: m));
        }
      }
    }
    return results;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = _query.trim();
    final conversations = _matchingConversations;
    final messages = _matchingMessages;

    return Scaffold(
      appBar: AppBar(
        title: Text('Search', style: theme.textTheme.titleLarge),
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            child: TextField(
              controller: _controller,
              autofocus: true,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search chats and messages',
                prefixIcon: const AppIcon(AppIconKind.search),
                suffixIcon: query.isEmpty
                    ? null
                    : IconButton(
                        icon: const AppIcon(AppIconKind.close),
                        onPressed: () {
                          _controller.clear();
                          setState(() => _query = '');
                        },
                      ),
              ),
            ),
          ),
          Expanded(
            child: query.isEmpty
                ? _HintState()
                : conversations.isEmpty && messages.isEmpty
                    ? _NoResultsState(query: query)
                    : ListView(
                        children: <Widget>[
                          if (conversations.isNotEmpty) ...<Widget>[
                            _SectionTitle(title: 'Conversations'),
                            ...conversations.map(
                              (c) => ConversationTile(
                                conversation: c,
                                onTap: () => widget.onOpenConversation(c),
                              ),
                            ),
                          ],
                          if (messages.isNotEmpty) ...<Widget>[
                            _SectionTitle(title: 'Messages'),
                            ...messages.map(
                              (hit) => ListTile(
                                leading: AppIcon(
                                  hit.message.isUser
                                      ? AppIconKind.user
                                      : AppIconKind.spark,
                                  size: 26,
                                  color: theme.colorScheme.primary,
                                ),
                                title: Text(
                                  hit.message.text,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                subtitle: Text(
                                  'in ${hit.conversation.title}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                onTap: () =>
                                    widget.onOpenConversation(hit.conversation),
                              ),
                            ),
                          ],
                          const SizedBox(height: 24),
                        ],
                      ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
      ),
    );
  }
}

class _HintState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            AppIcon(AppIconKind.search,
              size: 56,
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 16),
            Text(
              'Search everything',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Try "Lisbon", "email" or "routine".',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _NoResultsState extends StatelessWidget {
  const _NoResultsState({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            AppIcon(AppIconKind.searchOff,
              size: 56,
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 16),
            Text(
              'No results for "$query"',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Try a different word.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

import '../data/mock_data.dart';
import '../models/conversation.dart';
import '../models/message.dart';
import '../theme/app_theme.dart';
import '../widgets/agent_avatar.dart';
import '../widgets/composer.dart';
import '../widgets/mascot.dart';
import '../widgets/message_bubble.dart';
import '../widgets/pressable.dart';
import '../widgets/typing_indicator.dart';

/// The core chat screen: message list, typing indicator, suggestion
/// chips for a fresh chat, and the composer bar.
///
/// A local mock agent answers: after the user sends a message, a
/// typing indicator shows, then a canned reply is appended.
class ChatScreen extends StatefulWidget {
  const ChatScreen({
    super.key,
    required this.conversation,
    required this.onOpenAgent,
    required this.onOpenVoice,
    required this.onChanged,
    this.initialMessage,
  });

  final Conversation conversation;
  final VoidCallback onOpenAgent;

  /// Opens the full-screen voice conversation.
  final VoidCallback onOpenVoice;

  /// Optional first message, sent automatically (used by the prompt library).
  final String? initialMessage;

  /// Called after messages are added or the title changes, so the
  /// home list can refresh.
  final VoidCallback onChanged;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;
  bool _canSend = false;

  Conversation get _conversation => widget.conversation;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final canSend = _controller.text.trim().isNotEmpty;
      if (canSend != _canSend) {
        setState(() => _canSend = canSend);
      }
    });
    if (widget.initialMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _sendMessage(widget.initialMessage);
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  void _sendMessage([String? presetText]) {
    final raw = presetText ?? _controller.text;
    final text = raw.trim();
    if (text.isEmpty || _isTyping) return;

    final now = DateTime.now();
    setState(() {
      _conversation.messages.add(
        ChatMessage(
          id: 'm-${now.millisecondsSinceEpoch}',
          text: text,
          role: MessageRole.user,
          timestamp: now,
        ),
      );
      if (_conversation.title == 'New chat') {
        _conversation.title =
            text.length > 32 ? '${text.substring(0, 32)}…' : text;
      }
      _conversation.updatedAt = now;
      _controller.clear();
      _isTyping = true;
    });
    widget.onChanged();
    _scrollToBottom();

    // Mock agent "thinking" delay, then a canned reply.
    Future<void>.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      setState(() {
        _conversation.messages.add(
          ChatMessage(
            id: 'm-${DateTime.now().millisecondsSinceEpoch}',
            text: MockData.mockReplyFor(text),
            role: MessageRole.agent,
            timestamp: DateTime.now(),
          ),
        );
        _conversation.updatedAt = DateTime.now();
        _isTyping = false;
      });
      widget.onChanged();
      _scrollToBottom();
    });
  }

  void _onMicPressed() {
    widget.onOpenVoice();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEmpty = _conversation.messages.isEmpty;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const AppIcon(AppIconKind.arrowBack),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Row(
          children: <Widget>[
            const AgentAvatar(size: 40),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    _conversation.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium,
                  ),
                  Row(
                    children: <Widget>[
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: DesignTokens.success,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        _isTyping ? 'Thinking…' : 'Online · AI agent',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: <Widget>[
          IconButton(
            icon: const AppIcon(AppIconKind.info),
            tooltip: 'About this agent',
            onPressed: widget.onOpenAgent,
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: isEmpty && !_isTyping
                ? _WelcomeEmptyState(
                    onSuggestion: _sendMessage,
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    itemCount: _conversation.messages.length +
                        (_isTyping ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (_isTyping &&
                          index == _conversation.messages.length) {
                        return const TypingIndicator();
                      }
                      final message = _conversation.messages[index];
                      return FadeSlideIn(
                        key: ValueKey(message.id),
                        child: MessageBubble(message: message),
                      );
                    },
                  ),
          ),
          if (isEmpty && !_isTyping)
            _SuggestionChips(onSuggestion: _sendMessage),
          Composer(
            controller: _controller,
            onSend: () => _sendMessage(),
            onMic: _onMicPressed,
            sendEnabled: _canSend,
          ),
        ],
      ),
    );
  }
}

/// Empty-chat welcome: agent avatar, greeting and suggestion chips.
class _WelcomeEmptyState extends StatelessWidget {
  const _WelcomeEmptyState({required this.onSuggestion});

  final void Function(String text) onSuggestion;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Mascot(state: MascotState.happy, size: 112),
            const SizedBox(height: 24),
            Text(
              'Hello, I’m Ino.',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            Text(
              'Ask me anything — I can chat, write, plan and explain.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

/// Horizontal suggestion chips shown under a fresh chat.
class _SuggestionChips extends StatelessWidget {
  const _SuggestionChips({required this.onSuggestion});

  final void Function(String text) onSuggestion;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: MockData.suggestionChips.map((chip) {
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: ActionChip(
                label: Text(chip),
                onPressed: () => onSuggestion(chip),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

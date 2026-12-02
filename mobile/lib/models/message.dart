/// Who sent a chat message.
enum MessageRole { user, agent }

/// A single chat message.
///
/// Kept deliberately small: the real backend will add ids, tokens,
/// attachments and tool calls later.
class ChatMessage {
  ChatMessage({
    required this.id,
    required this.text,
    required this.role,
    required this.timestamp,
  });

  final String id;
  final String text;
  final MessageRole role;
  final DateTime timestamp;

  bool get isUser => role == MessageRole.user;
  bool get isAgent => role == MessageRole.agent;
}

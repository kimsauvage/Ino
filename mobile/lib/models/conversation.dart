import 'message.dart';

/// A conversation (one chat thread).
///
/// `title` and `messages` are mutable on purpose for this UI template:
/// the chat screen renames a fresh "New chat" from the first user message
/// and appends messages locally. The real data layer will replace this
/// with immutable models + a repository.
class Conversation {
  Conversation({
    required this.id,
    required this.title,
    required this.updatedAt,
    List<ChatMessage>? messages,
  }) : messages = messages ?? <ChatMessage>[];

  final String id;
  String title;
  DateTime updatedAt;
  final List<ChatMessage> messages;

  /// Short preview shown in the conversation list.
  String get lastMessagePreview {
    if (messages.isEmpty) return 'Start a conversation with Ino.';
    return messages.last.text;
  }

  /// Number of messages (used for the "New chat" empty state).
  bool get isEmpty => messages.isEmpty;
}

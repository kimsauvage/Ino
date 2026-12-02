import '../models/conversation.dart';
import '../models/message.dart';

/// Mock data for the UI template.
///
/// Everything here is local and fake. The real backend will replace
/// [sampleConversations] with a repository and [mockReplyFor] with a
/// real agent call.
class MockData {
  MockData._();

  /// Suggestion chips shown under a fresh chat.
  static const List<String> suggestionChips = <String>[
    'What can you do?',
    'Plan my day',
    'Summarize this text',
    'Write an email',
    'Explain quantum computing',
  ];

  /// Sample past conversations for the home screen.
  static List<Conversation> sampleConversations() {
    final now = DateTime.now();
    return <Conversation>[
      Conversation(
        id: 'c1',
        title: 'Trip to Lisbon',
        updatedAt: now.subtract(const Duration(minutes: 12)),
        messages: <ChatMessage>[
          ChatMessage(
            id: 'c1-m1',
            text: 'Plan a 3-day trip to Lisbon on a budget.',
            role: MessageRole.user,
            timestamp: now.subtract(const Duration(hours: 2)),
          ),
          ChatMessage(
            id: 'c1-m2',
            text:
                'Here is a 3-day Lisbon plan: Day 1 — Alfama and the castle, Day 2 — Belém and the riverfront, Day 3 — day trip to Sintra. Estimated budget: about €60/day including food and transport.',
            role: MessageRole.agent,
            timestamp: now.subtract(const Duration(hours: 2)),
          ),
        ],
      ),
      Conversation(
        id: 'c2',
        title: 'Morning routine',
        updatedAt: now.subtract(const Duration(hours: 3)),
        messages: <ChatMessage>[
          ChatMessage(
            id: 'c2-m1',
            text: 'Help me build a morning routine that actually sticks.',
            role: MessageRole.user,
            timestamp: now.subtract(const Duration(hours: 5)),
          ),
          ChatMessage(
            id: 'c2-m2',
            text:
                'Start small: one fixed wake-up time, 10 minutes of light, water before coffee, and a single 20-minute focus block. Add one habit per week, not five at once.',
            role: MessageRole.agent,
            timestamp: now.subtract(const Duration(hours: 5)),
          ),
        ],
      ),
      Conversation(
        id: 'c3',
        title: 'Email to my landlord',
        updatedAt: now.subtract(const Duration(days: 1, hours: 2)),
        messages: <ChatMessage>[
          ChatMessage(
            id: 'c3-m1',
            text: 'Write a polite email to my landlord about a leaking tap.',
            role: MessageRole.user,
            timestamp: now.subtract(const Duration(days: 1, hours: 3)),
          ),
          ChatMessage(
            id: 'c3-m2',
            text:
                'Here is a draft:\n\n"Hi [Name], I hope you are well. I noticed the kitchen tap has started leaking. Could we arrange a repair this week? I am available on weekday mornings. Thanks so much!"',
            role: MessageRole.agent,
            timestamp: now.subtract(const Duration(days: 1, hours: 3)),
          ),
        ],
      ),
      Conversation(
        id: 'c4',
        title: 'Learn Spanish fast',
        updatedAt: now.subtract(const Duration(days: 2)),
        messages: <ChatMessage>[
          ChatMessage(
            id: 'c4-m1',
            text: 'What is the fastest way to learn Spanish?',
            role: MessageRole.user,
            timestamp: now.subtract(const Duration(days: 2)),
          ),
          ChatMessage(
            id: 'c4-m2',
            text:
                'Daily speaking beats everything else: 15 minutes of conversation, 10 new words a day, and one show in Spanish with subtitles. Consistency for 90 days gets you further than a weekend crash course.',
            role: MessageRole.agent,
            timestamp: now.subtract(const Duration(days: 2)),
          ),
        ],
      ),
      Conversation(
        id: 'c5',
        title: 'Ideas for a birthday',
        updatedAt: now.subtract(const Duration(days: 4)),
        messages: <ChatMessage>[
          ChatMessage(
            id: 'c5-m1',
            text: 'Give me 5 original birthday gift ideas under \$50.',
            role: MessageRole.user,
            timestamp: now.subtract(const Duration(days: 4)),
          ),
          ChatMessage(
            id: 'c5-m2',
            text:
                '1. A quality notebook + pen set\n2. A small plant in a nice pot\n3. A cookbook from their favourite cuisine\n4. A puzzle or board game for two\n5. A framed photo from a shared memory',
            role: MessageRole.agent,
            timestamp: now.subtract(const Duration(days: 4)),
          ),
        ],
      ),
    ];
  }

  /// Very small keyword-based mock agent.
  ///
  /// Returns a canned reply for [input]. Replace with a real agent call.
  static String mockReplyFor(String input) {
    final text = input.toLowerCase();
    if (text.contains('what can you do') || text.contains('help')) {
      return 'I can chat, draft emails, plan your day, summarize text, '
          'explain complex topics and much more. Try one of the suggestions '
          'above, or just ask me anything.';
    }
    if (text.contains('plan my day') || text.contains('schedule')) {
      return 'Here is a simple plan for today:\n\n'
          '• 08:00 — Morning focus block (hardest task first)\n'
          '• 10:30 — Break and messages\n'
          '• 12:30 — Lunch, no screens\n'
          '• 14:00 — Meetings and admin\n'
          '• 17:30 — Review tomorrow, then stop\n\n'
          'Want me to adjust it around your calendar?';
    }
    if (text.contains('summar')) {
      return 'Paste the text you want summarized and I will give you the '
          'key points in 3–5 bullets, plus a one-line version if you need it.';
    }
    if (text.contains('email')) {
      return 'Sure — tell me who it is for, what it is about, and the tone '
          '(formal or friendly), and I will draft it for you.';
    }
    if (text.contains('thank')) {
      return 'You are welcome! Anything else I can help with?';
    }
    if (text.contains('hello') || text.contains('hi') || text.contains('hey')) {
      return 'Hello! Great to see you. What would you like to do today?';
    }
    return 'That is a great question. In this template I reply with a '
        'canned answer — once the real agent is connected, I will answer '
        'for real. Try asking me "What can you do?" to see what I will offer.';
  }
}

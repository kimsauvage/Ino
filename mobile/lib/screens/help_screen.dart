import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

/// Help & support: FAQ accordion + contact support (mock).
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  static const List<({String question, String answer})> _faqs =
      <({String question, String answer})>[
    (
      question: 'What can Ino do?',
      answer: 'Ino chats, writes, plans, summarizes and explains. '
          'It can also use tools like web search, files and calendar '
          'when you enable them in Tools.',
    ),
    (
      question: 'Is my data private?',
      answer: 'In this template everything stays on your device — '
          'there is no backend yet. The real version will explain '
          'exactly what is stored and let you delete it anytime.',
    ),
    (
      question: 'How does voice mode work?',
      answer: 'Tap the mic in a chat (or open Voice) and talk. '
          'Ino listens, thinks and answers out loud. Voice is '
          'simulated in this template.',
    ),
    (
      question: 'How do I delete a conversation?',
      answer: 'On the Chats tab, long-press a conversation to delete it. '
          'You can also clear all history from Settings → Clear history.',
    ),
    (
      question: 'What is the difference between Free and Pro?',
      answer: 'Free covers unlimited text chats. Pro adds priority '
          'answers, unlimited files and voice, long-term memory and '
          'early access to new tools. See Subscription in Settings.',
    ),
    (
      question: 'The app feels slow — what can I do?',
      answer: 'In this template all answers are simulated with a '
          '1.2 second delay. The real version streams answers '
          'as they are generated.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Help & support', style: theme.textTheme.titleLarge),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          Text(
            'Frequently asked questions',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          ..._faqs.map((faq) {
            return Card(
              child: ExpansionTile(
                title: Text(faq.question),
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    child: Text(
                      faq.answer,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(
                    'Still stuck?',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Our support team usually answers within one business day.',
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Support email: support@ino.app (placeholder).',
                          ),
                        ),
                      );
                    },
                    icon: const AppIcon(AppIconKind.mail),
                    label: const Text('Contact support'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

/// Prompt library: ready-made prompts grouped by category.
///
/// Tapping a prompt starts a new chat with it via [onUsePrompt].
class PromptsScreen extends StatelessWidget {
  const PromptsScreen({super.key, required this.onUsePrompt});

  final void Function(String prompt) onUsePrompt;

  static const Map<String, List<String>> _prompts =
      <String, List<String>>{
    'Writing': <String>[
      'Write a polite email to my landlord about a repair.',
      'Summarize this article in 5 bullet points.',
      'Rewrite this message in a more formal tone.',
      'Draft a short bio for my LinkedIn profile.',
    ],
    'Planning': <String>[
      'Plan my day around 3 meetings and gym.',
      'Plan a 3-day trip to Lisbon on a budget.',
      'Make a weekly meal plan under \$60.',
      'Help me prepare for a job interview tomorrow.',
    ],
    'Learning': <String>[
      'Explain quantum computing like I am 12.',
      'Give me a 30-day plan to learn Spanish.',
      'Quiz me on French verbs, 5 questions.',
      'What is the difference between a stock and a bond?',
    ],
    'Coding': <String>[
      'Explain this Python error in plain English.',
      'Write a Flutter widget for a settings row.',
      'Review this function and suggest improvements.',
      'How do I sort a list of maps in Dart?',
    ],
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Prompt library', style: theme.textTheme.titleLarge),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: <Widget>[
          Text(
            'Tap a prompt to start a chat with it.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          ..._prompts.entries.map((entry) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 20, bottom: 8),
                  child: Text(
                    entry.key.toUpperCase(),
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                Card(
                  child: Column(
                    children: entry.value.map((prompt) {
                      return ListTile(
                        leading: AppIcon(AppIconKind.bolt,
                          color: theme.colorScheme.primary,
                        ),
                        title: Text(prompt),
                        trailing: const AppIcon(AppIconKind.chevronRight, size: 20),
                        onTap: () => onUsePrompt(prompt),
                      );
                    }).toList(),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

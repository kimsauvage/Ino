import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/agent_avatar.dart';

/// What the agent can do: capability cards + how it works.
class AgentScreen extends StatelessWidget {
  const AgentScreen({
    super.key,
    required this.onStartChat,
    required this.onOpenPrompts,
    required this.onOpenTools,
  });

  final VoidCallback onStartChat;

  /// Opens the prompt library.
  final VoidCallback onOpenPrompts;

  /// Opens the tools & integrations list.
  final VoidCallback onOpenTools;

  Widget _capabilityCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(icon, color: theme.colorScheme.primary),
            ),
            const SizedBox(height: 12),
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              description,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _stepRow(BuildContext context, String number, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          CircleAvatar(
            radius: 13,
            backgroundColor: AppColors.amber,
            foregroundColor: AppColors.navyDark,
            child: Text(
              number,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Agent', style: theme.textTheme.titleLarge),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: <Widget>[
                    const AgentAvatar(size: 64),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text('Ino', style: theme.textTheme.titleLarge),
                          const SizedBox(height: 4),
                          Text(
                            'Your AI agent',
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: <Widget>[
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: AppColors.online,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Online',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('Capabilities', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.95,
              children: <Widget>[
                _capabilityCard(
                  context,
                  icon: Icons.chat_bubble_outline,
                  title: 'Chat',
                  description: 'Ask questions, brainstorm and get answers.',
                ),
                _capabilityCard(
                  context,
                  icon: Icons.mic_outlined,
                  title: 'Voice',
                  description: 'Talk hands-free and hear replies read aloud.',
                ),
                _capabilityCard(
                  context,
                  icon: Icons.folder_outlined,
                  title: 'Files',
                  description: 'Attach documents and images to discuss.',
                ),
                _capabilityCard(
                  context,
                  icon: Icons.build_outlined,
                  title: 'Tools',
                  description: 'Search, summaries, plans and calculations.',
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text('How it works', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: <Widget>[
                    _stepRow(context, '1', 'Type or speak your request.'),
                    _stepRow(context, '2', 'Ino thinks and uses its tools.'),
                    _stepRow(context, '3', 'You get a clear, useful answer.'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onStartChat,
              child: const Text('Start a new chat'),
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onOpenPrompts,
                    icon: const Icon(Icons.bolt_outlined),
                    label: const Text('Prompts'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onOpenTools,
                    icon: const Icon(Icons.build_outlined),
                    label: const Text('Tools'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Capabilities are UI placeholders in this template — '
              'the real agent logic comes next.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

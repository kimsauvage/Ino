import 'package:flutter/material.dart';
import '../widgets/app_icons.dart';

import '../theme/app_theme.dart';
import '../widgets/app_icons.dart';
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
    required AppIconKind icon,
    required String title,
    required String description,
  }) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
              ),
              child: AppIcon(icon, size: 26, color: theme.colorScheme.primary),
            ),
            const SizedBox(height: 16),
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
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
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          CircleAvatar(
            radius: 15,
            backgroundColor: DesignTokens.accent,
            foregroundColor: DesignTokens.ink,
            child: Text(
              number,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 16),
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
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: <Widget>[
                    const AgentAvatar(size: 72),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text('Ino', style: theme.textTheme.titleLarge),
                          const SizedBox(height: 8),
                          Text(
                            'Your AI agent',
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 8),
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
            const SizedBox(height: 24),
            Text('Capabilities', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.95,
              children: <Widget>[
                _capabilityCard(
                  context,
                  icon: AppIconKind.chat,
                  title: 'Chat',
                  description: 'Ask questions, brainstorm and get answers.',
                ),
                _capabilityCard(
                  context,
                  icon: AppIconKind.mic,
                  title: 'Voice',
                  description: 'Talk hands-free and hear replies read aloud.',
                ),
                _capabilityCard(
                  context,
                  icon: AppIconKind.folder,
                  title: 'Files',
                  description: 'Attach documents and images to discuss.',
                ),
                _capabilityCard(
                  context,
                  icon: AppIconKind.wrench,
                  title: 'Tools',
                  description: 'Search, summaries, plans and calculations.',
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('How it works', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: <Widget>[
                    _stepRow(context, '1', 'Type or speak your request.'),
                    _stepRow(context, '2', 'Ino thinks and uses its tools.'),
                    _stepRow(context, '3', 'You get a clear, useful answer.'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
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
                    icon: const AppIcon(AppIconKind.bolt),
                    label: const Text('Prompts'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onOpenTools,
                    icon: const AppIcon(AppIconKind.wrench),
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

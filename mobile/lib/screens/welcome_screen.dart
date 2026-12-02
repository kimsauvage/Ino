import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/agent_avatar.dart';

/// First screen: logo, tagline, feature highlights, "Start chatting".
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.onStart,
    required this.onSignIn,
    required this.onSignUp,
  });

  final VoidCallback onStart;

  /// Opens the sign-in screen.
  final VoidCallback onSignIn;

  /// Opens the sign-up screen.
  final VoidCallback onSignUp;

  Widget _featureRow(BuildContext context, IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: <Widget>[
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(
              icon,
              size: 20,
              color: Theme.of(context).colorScheme.primary,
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
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Spacer(flex: 2),
              Center(
                child: AgentAvatar(size: 96),
              ),
              const SizedBox(height: 24),
              Text(
                'Ino',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(fontSize: 36),
              ),
              const SizedBox(height: 8),
              Text(
                'Your AI agent, ready to help.\nChat, plan, write and create — in one place.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),
              _featureRow(context, Icons.chat_bubble_outline,
                  'Chat with an agent that remembers context'),
              _featureRow(context, Icons.mic_outlined,
                  'Talk with your voice, hands-free'),
              _featureRow(
                  context, Icons.folder_outlined, 'Attach files and images'),
              _featureRow(context, Icons.build_outlined,
                  'Use tools: search, summaries, plans and more'),
              const Spacer(flex: 2),
              ElevatedButton(
                onPressed: onStart,
                child: const Text('Start chatting'),
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onSignIn,
                      child: const Text('Sign in'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onSignUp,
                      child: const Text('Create account'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: onStart,
                child: const Text('Continue as guest'),
              ),
              const SizedBox(height: 16),
              Text(
                'Ino 1.0.0 — UI template, no account required.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

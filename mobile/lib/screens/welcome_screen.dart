import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/app_icons.dart';
import '../widgets/mascot.dart';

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

  Widget _featureRow(BuildContext context, AppIconKind icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
            ),
            child: AppIcon(
              icon,
              size: 24,
              color: Theme.of(context).colorScheme.primary,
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
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Spacer(flex: 2),
              const Center(
                child: Mascot(state: MascotState.happy, size: 136),
              ),
              const SizedBox(height: 40),
              Text(
                'Ino',
                textAlign: TextAlign.center,
                style: theme.textTheme.displayLarge?.copyWith(fontSize: 40),
              ),
              const SizedBox(height: 12),
              Text(
                'Your AI agent, ready to help.\nChat, plan, write and create — in one place.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isDark
                      ? DesignTokens.inkSecondaryDark
                      : DesignTokens.inkSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),
              _featureRow(context, AppIconKind.chat,
                  'Chat with an agent that remembers context'),
              _featureRow(context, AppIconKind.mic,
                  'Talk with your voice, hands-free'),
              _featureRow(
                  context, AppIconKind.folder, 'Attach files and images'),
              _featureRow(context, AppIconKind.wrench,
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
                  const SizedBox(width: 16),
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

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/app_icons.dart';

/// Subscription: Free vs Pro plans (mock checkout).
class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  Widget _featureRow(BuildContext context, String text, {bool included = true}) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: <Widget>[
          AppIcon(
            included ? AppIconKind.checkCircle : AppIconKind.close,
            size: 24,
            color: included ? DesignTokens.success : DesignTokens.error,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: theme.textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }

  Widget _planCard(
    BuildContext context, {
    required String name,
    required String price,
    required String tagline,
    required List<({String text, bool included})> features,
    required bool isPro,
    required VoidCallback? onAction,
    required String actionLabel,
  }) {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusCard),
        side: BorderSide(
          color: isPro ? DesignTokens.accent : theme.dividerColor,
          width: isPro ? 2 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                Text(name, style: theme.textTheme.titleLarge),
                const Spacer(),
                if (isPro)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: DesignTokens.accent,
                      borderRadius: BorderRadius.circular(DesignTokens.radiusInput),
                    ),
                    child: const Text(
                      'RECOMMENDED',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: DesignTokens.ink,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(price, style: theme.textTheme.headlineMedium),
            const SizedBox(height: 4),
            Text(tagline, style: theme.textTheme.bodySmall),
            const SizedBox(height: 12),
            ...features.map(
              (f) => _featureRow(context, f.text, included: f.included),
            ),
            const SizedBox(height: 16),
            if (onAction != null)
              ElevatedButton(
                onPressed: onAction,
                child: Text(actionLabel),
              )
            else
              OutlinedButton(
                onPressed: null,
                child: Text(actionLabel),
              ),
          ],
        ),
      ),
    );
  }

  void _showUpgradeDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Upgrade to Pro'),
          content: const Text(
            'Checkout is a placeholder in this template — '
            'no payment is processed.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Subscription', style: theme.textTheme.titleLarge),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          _planCard(
            context,
            name: 'Free',
            price: '\$0',
            tagline: 'Your current plan',
            features: const <({String text, bool included})>[
              (text: 'Unlimited text chats', included: true),
              (text: 'Basic voice mode', included: true),
              (text: '3 files per chat', included: true),
              (text: 'Priority answers', included: false),
              (text: 'Long-term memory', included: false),
            ],
            isPro: false,
            onAction: null,
            actionLabel: 'Current plan',
          ),
          const SizedBox(height: 16),
          _planCard(
            context,
            name: 'Pro',
            price: '\$9.99 / month',
            tagline: 'For heavy daily use',
            features: const <({String text, bool included})>[
              (text: 'Everything in Free', included: true),
              (text: 'Priority answers, no waiting', included: true),
              (text: 'Unlimited files and voice', included: true),
              (text: 'Long-term memory', included: true),
              (text: 'Early access to new tools', included: true),
            ],
            isPro: true,
            onAction: () => _showUpgradeDialog(context),
            actionLabel: 'Upgrade to Pro',
          ),
          const SizedBox(height: 16),
          Text(
            'Cancel anytime. Prices in USD, taxes may apply.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/conversation.dart';
import '../theme/design_tokens.dart';
import 'app_icons.dart';
import 'pressable.dart';

/// One row in the conversations list: quiet icon tile, title, preview,
/// time. Wrapped in [Pressable] so the whole row answers the touch
/// with a soft scale.
class ConversationTile extends StatelessWidget {
  const ConversationTile({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  final Conversation conversation;
  final VoidCallback onTap;

  String _timeLabel(DateTime time) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final thatDay = DateTime(time.year, time.month, time.day);
    final diffDays = today.difference(thatDay).inDays;
    if (diffDays == 0) {
      final h = time.hour.toString().padLeft(2, '0');
      final m = time.minute.toString().padLeft(2, '0');
      return '$h:$m';
    }
    if (diffDays == 1) return 'Yesterday';
    if (diffDays < 7) {
      const weekdays = <String>[
        'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun',
      ];
      return weekdays[time.weekday - 1];
    }
    return '${time.day}/${time.month}/${time.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Pressable(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.space20,
          vertical: DesignTokens.space16,
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: isDark
                    ? DesignTokens.surfaceMutedDark
                    : DesignTokens.surfaceMuted,
                borderRadius: BorderRadius.circular(
                  DesignTokens.radiusCard,
                ),
              ),
              child: Center(
                child: AppIcon(
                  AppIconKind.chat,
                  size: 26,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(width: DesignTokens.space16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    conversation.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: DesignTokens.space4),
                  Text(
                    conversation.lastMessagePreview,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: DesignTokens.space12),
            Text(
              _timeLabel(conversation.updatedAt),
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

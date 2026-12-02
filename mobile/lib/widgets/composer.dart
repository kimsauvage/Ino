import 'package:flutter/material.dart';

import '../theme/design_tokens.dart';
import 'app_icons.dart';
import 'pressable.dart';

/// Composer bar at the bottom of the chat screen — Muse-style:
/// one rounded field with a hairline border, mic inside the field,
/// and a solid ink circular send button.
///
/// The field grows with the text (up to 5 lines); the send button is
/// enabled only when there is text to send.
class Composer extends StatelessWidget {
  const Composer({
    super.key,
    required this.controller,
    required this.onSend,
    required this.onMic,
    required this.sendEnabled,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onMic;
  final bool sendEnabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      color: theme.scaffoldBackgroundColor,
      child: SafeArea(
        top: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  border: Border.all(
                    color: isDark
                        ? DesignTokens.hairlineDark
                        : DesignTokens.hairline,
                  ),
                  borderRadius: BorderRadius.circular(
                    DesignTokens.radiusInput,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    Expanded(
                      child: TextField(
                        controller: controller,
                        minLines: 1,
                        maxLines: 5,
                        textCapitalization: TextCapitalization.sentences,
                        style: DesignTokens.body.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                        decoration: const InputDecoration(
                          hintText: 'Message Ino…',
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.fromLTRB(20, 16, 8, 16),
                        ),
                        onSubmitted: (_) {
                          if (sendEnabled) onSend();
                        },
                      ),
                    ),
                    IconButton(
                      icon: const AppIcon(AppIconKind.mic),
                      tooltip: 'Voice input',
                      color: theme.colorScheme.onSurfaceVariant,
                      onPressed: onMic,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Pressable(
              onTap: sendEnabled ? onSend : () {},
              enabled: sendEnabled,
              borderRadius:
                  BorderRadius.circular(DesignTokens.radiusPill),
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: sendEnabled
                      ? (isDark
                          ? DesignTokens.inkDark
                          : DesignTokens.ink)
                      : (isDark
                          ? DesignTokens.surfaceMutedDark
                          : DesignTokens.surfaceMuted),
                  shape: BoxShape.circle,
                  boxShadow:
                      sendEnabled ? DesignTokens.shadowFloat : null,
                ),
                child: Center(
                  child: AppIcon(
                    AppIconKind.send,
                    size: 26,
                    color: sendEnabled
                        ? (isDark
                            ? DesignTokens.onInkDark
                            : DesignTokens.onInk)
                        : (isDark
                            ? DesignTokens.inkTertiaryDark
                            : DesignTokens.inkTertiary),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

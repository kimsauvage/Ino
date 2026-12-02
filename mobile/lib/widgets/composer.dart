import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Composer bar at the bottom of the chat screen:
/// text field + mic/voice button + send button.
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
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Expanded(
              child: TextField(
                controller: controller,
                minLines: 1,
                maxLines: 5,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'Message Ino…',
                  suffixIcon: IconButton(
                    icon: const Icon(CupertinoIcons.mic),
                    tooltip: 'Voice input',
                    onPressed: onMic,
                  ),
                ),
                onSubmitted: (_) {
                  if (sendEnabled) onSend();
                },
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 48,
              height: 48,
              child: ElevatedButton(
                onPressed: sendEnabled ? onSend : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      isDark ? AppColors.amber : AppColors.navy,
                  foregroundColor:
                      isDark ? AppColors.navyDark : Colors.white,
                  padding: EdgeInsets.zero,
                  shape: const CircleBorder(),
                  minimumSize: const Size(48, 48),
                ),
                child: const Icon(Icons.arrow_upward, size: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

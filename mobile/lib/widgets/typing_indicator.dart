import 'package:flutter/material.dart';

import '../theme/design_tokens.dart';
import 'mascot.dart';

/// "Agent is typing" indicator: the mascot thinking, next to a quiet
/// bubble with three pulsing dots.
class TypingIndicator extends StatefulWidget {
  const TypingIndicator({super.key});

  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _dot(double delay) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = (_controller.value + delay) % 1.0;
        final opacity = 0.3 + 0.7 * (1 - (t - 0.5).abs() * 2).clamp(0.0, 1.0);
        return Opacity(
          opacity: opacity,
          child: child,
        );
      },
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: Theme.of(context)
              .colorScheme
              .onSurface
              .withValues(alpha: 0.55),
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Mascot(
            state: MascotState.thinking,
            size: 40,
            interactive: false,
            tiltEnabled: false,
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: DesignTokens.space20,
              vertical: DesignTokens.space12,
            ),
            decoration: BoxDecoration(
              color: isDark
                  ? DesignTokens.surfaceMutedDark
                  : DesignTokens.surfaceMuted,
              borderRadius: BubbleStyle.agent,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                _dot(0.0),
                const SizedBox(width: 5),
                _dot(0.33),
                const SizedBox(width: 5),
                _dot(0.66),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

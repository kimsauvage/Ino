import 'package:flutter/material.dart';

import '../theme/design_tokens.dart';
import 'mascot.dart';

/// Shared agent avatar used across the app (chat bubbles, app bars,
/// welcome screen, agent screen, profile screen).
///
/// Tries the generated avatar asset first
/// (`assets/images/agent_avatar.png`, shown in a soft rounded square)
/// and falls back to the drawn mascot [Mascot] — flat, no gradient,
/// no glow — so the UI never breaks and the character stays
/// consistent everywhere.
class AgentAvatar extends StatelessWidget {
  const AgentAvatar({super.key, this.size = 40});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          size * DesignTokens.radiusCard / 40,
        ),
        child: Image.asset(
          'assets/images/agent_avatar.png',
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Mascot(
            size: size,
            interactive: false,
            tiltEnabled: false,
          ),
        ),
      ),
    );
  }
}

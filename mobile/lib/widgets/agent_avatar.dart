import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Shared agent avatar used across the app (chat bubbles, app bars,
/// welcome screen, agent screen, profile screen).
///
/// Tries the generated avatar asset first
/// (`assets/images/agent_avatar.png`) and falls back to the gradient
/// spark mark when the asset is missing, so the UI never breaks.
class AgentAvatar extends StatelessWidget {
  const AgentAvatar({super.key, this.size = 40});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: ClipOval(
        child: Image.asset(
          'assets/images/agent_avatar.png',
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              _FallbackAvatar(size: size),
        ),
      ),
    );
  }
}

class _FallbackAvatar extends StatelessWidget {
  const _FallbackAvatar({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[AppColors.navy, AppColors.navyLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.auto_awesome,
        color: AppColors.amber,
        size: size * 0.55,
      ),
    );
  }
}

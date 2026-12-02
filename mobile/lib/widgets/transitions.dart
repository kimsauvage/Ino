import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// FadeSlidePageRoute — smooth screen transitions for the Ino app.
// ---------------------------------------------------------------------------

// Light palette (local consts; no theme file exists yet).
const Color _kPaper = Color(0xFFFAF7F1);
const Color _kSurfaceLight = Color(0xFFFFFFFF);
const Color _kMutedLight = Color(0xFFF2EEE6);
const Color _kInkLight = Color(0xFF1C1917);
const Color _kInkSecondaryLight = Color(0xFF6E675F);
const Color _kHairlineLight = Color(0xFFE7E0D3);
const Color _kAccentLight = Color(0xFFB07E2E);
const Color _kAccentInkLight = Color(0xFF8A5E14);
const Color _kAccentSoftLight = Color(0xFFF7EBD2);

// Dark palette.
const Color _kBgDark = Color(0xFF171310);
const Color _kSurfaceDark = Color(0xFF211C17);
const Color _kMutedDark = Color(0xFF2C2620);
const Color _kInkDark = Color(0xFFF5F0E6);
const Color _kInkSecondaryDark = Color(0xFFB0A696);
const Color _kHairlineDark = Color(0xFF38312A);
const Color _kAccentDark = Color(0xFFD9A441);
const Color _kAccentSoftDark = Color(0xFF3A2C15);

// Semantic palette.
const Color _kSuccess = Color(0xFF5F7D5A);
const Color _kWarning = Color(0xFFB07E2E);
const Color _kError = Color(0xFFB0512F);

/// A page route that fades the new screen in while sliding it up 12 px.
///
/// Duration is ~220 ms with an easeOut curve, for smooth screen transitions.
///
/// Example:
/// ```dart
/// Navigator.of(context).push(
///   FadeSlidePageRoute<void>(page: const ChatScreen()),
/// );
/// ```
class FadeSlidePageRoute<T> extends PageRouteBuilder<T> {
  FadeSlidePageRoute({
    required Widget page,
    super.settings,
    this.duration = const Duration(milliseconds: 220),
    this.slideOffset = 12.0,
  }) : super(
          transitionDuration: duration,
          reverseTransitionDuration: duration,
          pageBuilder:
              (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) =>
                  page,
          transitionsBuilder:
              (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
            Widget child,
          ) {
            final CurvedAnimation curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
            );
            // SlideTransition offsets are fractions of the screen size,
            // so a true 12 px slide needs a pixel Transform.translate.
            return FadeTransition(
              opacity: curved,
              child: AnimatedBuilder(
                animation: curved,
                builder: (BuildContext context, Widget? child) {
                  return Transform.translate(
                    offset: Offset(0, (1.0 - curved.value) * slideOffset),
                    child: child,
                  );
                },
                child: child,
              ),
            );
          },
        );

  /// Transition duration. Defaults to ~220 ms.
  final Duration duration;

  /// Slide distance in logical pixels. Defaults to 12.
  final double slideOffset;
}

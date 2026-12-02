import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// Pressable + FadeSlideIn — micro-interactions for the Ino app.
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

/// A wrapper that adds a press micro-interaction to any child.
///
/// On press the child scales down to [scale] (default 0.96) and springs
/// back with an elastic curve over ~300 ms, with a subtle Material ripple
/// (InkWell with a faint splash) on top.
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.onTap,
    required this.child,
    this.borderRadius,
    this.enabled = true,
    this.scale = 0.96,
  });

  /// Called when the widget is tapped. Null disables the tap.
  final VoidCallback? onTap;

  /// The content to press.
  final Widget child;

  /// Corner radius applied to the ripple clip and the scale container.
  /// Defaults to 12 logical pixels when null.
  final BorderRadius? borderRadius;

  /// When false, the widget does not react to taps or scale.
  final bool enabled;

  /// Scale applied while pressed. Defaults to 0.96.
  final double scale;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: widget.scale).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void didUpdateWidget(covariant Pressable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scale != widget.scale) {
      _scaleAnimation = Tween<double>(begin: 1.0, end: widget.scale).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOut),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _isActive => widget.enabled && widget.onTap != null;

  void _onTapDown(TapDownDetails details) {
    if (!_isActive) return;
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    if (!_isActive) return;
    _controller.reverse();
  }

  void _onTapCancel() {
    if (!_isActive) return;
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius =
        widget.borderRadius ?? BorderRadius.circular(12);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color splashColor = (isDark ? _kAccentDark : _kAccentLight)
        .withValues(alpha: 0.12);

    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (BuildContext context, Widget? child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Material(
            color: Colors.transparent,
            borderRadius: radius,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: _isActive ? widget.onTap : null,
              onTapDown: _onTapDown,
              onTapUp: _onTapUp,
              onTapCancel: _onTapCancel,
              borderRadius: radius,
              splashColor: splashColor,
              highlightColor: splashColor.withValues(alpha: 0.06),
              child: widget.child,
            ),
          ),
        );
      },
    );
  }
}

/// Fades and slides its child in on first build — for message entry.
///
/// Opacity 0 -> 1 and translateY 8 -> 0 over ~250 ms with an easeOut curve.
class FadeSlideIn extends StatefulWidget {
  const FadeSlideIn({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 250),
    this.slideOffset = 8.0,
  });

  /// The content to animate in.
  final Widget child;

  /// Animation duration. Defaults to ~250 ms.
  final Duration duration;

  /// Starting vertical offset in logical pixels. Defaults to 8.
  final double slideOffset;

  @override
  State<FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<FadeSlideIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<double> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _offset = Tween<double>(begin: widget.slideOffset, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.translate(
            offset: Offset(0, _offset.value),
            child: widget.child,
          ),
        );
      },
    );
  }
}

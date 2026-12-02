import 'dart:math' as math;

import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// Ino mascot — drawn entirely in code with CustomPainter (no image assets).
//
// New character (redesigned from scratch): a soft rounded pebble —
// slightly wider at the bottom, solid ink body, two BIG expressive
// eyes (white sclera, ink pupil, tiny highlight), a small warm smile,
// tiny arms, and two small amber feet as the single amber accent.
// No antenna, no robot parts, no glow. Flat, friendly, modern —
// in the spirit of good product mascots (Duolingo, Notion).
// ---------------------------------------------------------------------------

// Light palette.
const Color _kPaper = Color(0xFFFAF7F1);
const Color _kInkLight = Color(0xFF1C1917);
const Color _kAccentLight = Color(0xFFB07E2E);

// Dark palette.
const Color _kInkDark = Color(0xFFF5F0E6);
const Color _kAccentDark = Color(0xFFD9A441);

/// The mascot's current expression / activity.
enum MascotState { idle, listening, thinking, speaking, happy }

/// A friendly pebble-shaped mascot named Ino, drawn entirely in code.
///
/// Tap it (when [interactive] is true) and it jumps, waves and smiles.
/// Drag it (when [tiltEnabled] is true) to tilt it in 3D; it springs
/// back to centre on release.
class Mascot extends StatefulWidget {
  const Mascot({
    super.key,
    this.state = MascotState.idle,
    this.size = 72,
    this.interactive = true,
    this.tiltEnabled = true,
  });

  /// Current expression / activity.
  final MascotState state;

  /// Width and height of the square mascot box, in logical pixels.
  final double size;

  /// Whether tapping triggers the jump + wave + happy reaction.
  final bool interactive;

  /// Whether dragging tilts the mascot in 3D (rotateX / rotateY).
  final bool tiltEnabled;

  @override
  State<Mascot> createState() => _MascotState();
}

class _MascotState extends State<Mascot> with TickerProviderStateMixin {
  late final AnimationController _breathController;
  late final AnimationController _blinkController;
  late final AnimationController _tapController;
  late final AnimationController _speakController;
  late final AnimationController _tiltReturnController;

  // Tilt in radians, driven by drag. Clamped to about +/-0.18 rad.
  double _tiltX = 0;
  double _tiltY = 0;
  double _tiltStartX = 0;
  double _tiltStartY = 0;

  // The state shown while the tap reaction is running.
  MascotState? _tapOverrideState;

  @override
  void initState() {
    super.initState();

    // Gentle breathing: scale 1.0 <-> 1.03, ~2.4 s loop.
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);

    // Blink: driven by a short animation, re-triggered on a timer.
    _blinkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _scheduleBlink();

    // Tap reaction: jump + wave, ~900 ms total.
    _tapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    // Speaking mouth: continuous pulse loop.
    _speakController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();

    _tiltReturnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
  }

  void _scheduleBlink() {
    Future<void>.delayed(const Duration(milliseconds: 3500), () {
      if (!mounted) return;
      _blinkController.forward().then((_) {
        if (!mounted) return;
        _blinkController.reverse().then((_) {
          if (!mounted) return;
          _scheduleBlink();
        });
      });
    });
  }

  @override
  void dispose() {
    _breathController.dispose();
    _blinkController.dispose();
    _tapController.dispose();
    _speakController.dispose();
    _tiltReturnController.dispose();
    super.dispose();
  }

  void _onTap() {
    if (!widget.interactive) return;
    if (_tapController.isAnimating) return;
    setState(() => _tapOverrideState = MascotState.happy);
    _tapController.forward(from: 0).then((_) {
      if (!mounted) return;
      setState(() => _tapOverrideState = null);
    });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (!widget.tiltEnabled) return;
    setState(() {
      _tiltY =
          (_tiltY + details.delta.dx * 0.004).clamp(-0.18, 0.18).toDouble();
      _tiltX =
          (_tiltX - details.delta.dy * 0.004).clamp(-0.18, 0.18).toDouble();
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (!widget.tiltEnabled) return;
    _tiltStartX = _tiltX;
    _tiltStartY = _tiltY;
    _tiltReturnController.forward(from: 0).then((_) {
      if (!mounted) return;
      setState(() {
        _tiltX = 0;
        _tiltY = 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final MascotState effectiveState = _tapOverrideState ?? widget.state;

    return AnimatedBuilder(
      animation: Listenable.merge(<Listenable>[
        _breathController,
        _blinkController,
        _tapController,
        _speakController,
        _tiltReturnController,
      ]),
      builder: (BuildContext context, Widget? child) {
        // Spring the tilt back to 0 while the return animation runs.
        final double tiltProgress = _tiltReturnController.isAnimating
            ? Curves.easeOut.transform(_tiltReturnController.value)
            : 1.0;
        final double tiltX = _tiltReturnController.isAnimating
            ? _tiltStartX * (1.0 - tiltProgress)
            : _tiltX;
        final double tiltY = _tiltReturnController.isAnimating
            ? _tiltStartY * (1.0 - tiltProgress)
            : _tiltY;

        // Breathing: scale 1.0 <-> 1.03, plus a slight sway.
        final double breath =
            1.0 + 0.03 * Curves.easeInOut.transform(_breathController.value);
        final double sway = math.sin(_breathController.value * math.pi) * 0.02;

        // Blink: eyes scaleY to ~0.1 briefly (blink value 0 = open, 1 = shut).
        final double blink = Curves.easeInOut.transform(_blinkController.value);

        // Tap reaction: jump up ~-14 px with an elastic return, wave arm.
        final double jump = _tapController.isAnimating
            ? -14.0 *
                math.sin(
                  Curves.elasticOut.transform(_tapController.value) * math.pi,
                )
            : 0.0;
        final double wave = _tapController.isAnimating
            ? math.sin(_tapController.value * math.pi * 3) * 0.5
            : 0.0;

        return GestureDetector(
          onTap: widget.interactive ? _onTap : null,
          onPanUpdate: widget.tiltEnabled ? _onPanUpdate : null,
          onPanEnd: widget.tiltEnabled ? _onPanEnd : null,
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.0015)
              ..rotateX(tiltX)
              ..rotateY(tiltY),
            child: SizedBox(
              width: widget.size,
              height: widget.size,
              child: CustomPaint(
                painter: _MascotPainter(
                  state: effectiveState,
                  breathScale: breath,
                  sway: sway,
                  blinkAmount: blink,
                  jumpOffset: jump,
                  waveAmount: wave,
                  tiltX: tiltX,
                  tiltY: tiltY,
                  speakTime: _speakController.value,
                  isDark: isDark,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MascotPainter extends CustomPainter {
  _MascotPainter({
    required this.state,
    required this.breathScale,
    required this.sway,
    required this.blinkAmount,
    required this.jumpOffset,
    required this.waveAmount,
    required this.tiltX,
    required this.tiltY,
    required this.speakTime,
    required this.isDark,
  });

  final MascotState state;
  final double breathScale;
  final double sway;
  final double blinkAmount;
  final double jumpOffset;
  final double waveAmount;
  final double tiltX;
  final double tiltY;
  final double speakTime;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double u = w / 72.0; // unit scale: designed on a 72x72 box

    // Theme-aware colours: ink pebble on light, paper pebble on dark.
    // Eyes are the opposite colour; the feet carry the single amber accent.
    final Color bodyColor = isDark ? _kInkDark : _kInkLight;
    final Color faceColor = isDark ? _kInkLight : _kPaper;
    final Color accent = isDark ? _kAccentDark : _kAccentLight;

    final Paint bodyPaint = Paint()..color = bodyColor;
    final Paint facePaint = Paint()..color = faceColor;
    final Paint accentPaint = Paint()..color = accent;

    final double cx = w / 2;

    // --- Ground shadow (shrinks while jumping) ---------------------------
    final double jumpFactor =
        jumpOffset == 0 ? 0 : (-jumpOffset / 14.0).clamp(0.0, 1.0);
    final Paint shadowPaint = Paint()
      ..color = (isDark ? _kPaper : _kInkLight)
          .withValues(alpha: (0.10 * (1.0 - jumpFactor * 0.6)));
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, h * 0.94),
        width: 34 * u * (1.0 - jumpFactor * 0.25),
        height: 4.5 * u,
      ),
      shadowPaint,
    );

    canvas.save();
    // Breathing scale + sway around the centre, then the tap jump.
    canvas.translate(w / 2, h / 2);
    canvas.scale(breathScale);
    canvas.rotate(sway * 0.4);
    canvas.translate(0, jumpOffset);
    canvas.translate(-w / 2, -h / 2);

    // --- Amber feet: two small ovals peeking out under the body ---------
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx - 11 * u, h * 0.875),
        width: 13 * u,
        height: 5.5 * u,
      ),
      accentPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx + 11 * u, h * 0.875),
        width: 13 * u,
        height: 5.5 * u,
      ),
      accentPaint,
    );

    // --- Tiny arms (stroked, round caps) ---------------------------------
    final Paint armPaint = Paint()
      ..color = bodyColor
      ..strokeWidth = 5.0 * u
      ..strokeCap = StrokeCap.round;

    // Left arm: small nub resting at the side.
    canvas.drawLine(
      Offset(cx - 24 * u, h * 0.60),
      Offset(cx - 31 * u, h * 0.70),
      armPaint,
    );

    // Right arm: waves when happy / tapped, otherwise rests down.
    final bool waving = state == MascotState.happy || waveAmount != 0;
    final Offset rightStart = Offset(cx + 24 * u, h * 0.60);
    final Offset rightEnd = waving
        ? Offset(
            cx + 31 * u,
            h * 0.44 + waveAmount * 5 * u,
          )
        : Offset(cx + 31 * u, h * 0.70);
    canvas.drawLine(rightStart, rightEnd, armPaint);

    // --- Body: soft pebble, slightly wider at the bottom -----------------
    // Egg-like silhouette: narrow rounded top, full round bottom.
    final Path pebble = Path()
      ..moveTo(cx, h * 0.17)
      ..cubicTo(cx + 14 * u, h * 0.17, cx + 26 * u, h * 0.35, cx + 26 * u,
          h * 0.55)
      ..cubicTo(cx + 26 * u, h * 0.75, cx + 14 * u, h * 0.86, cx, h * 0.86)
      ..cubicTo(cx - 14 * u, h * 0.86, cx - 26 * u, h * 0.75, cx - 26 * u,
          h * 0.55)
      ..cubicTo(cx - 26 * u, h * 0.35, cx - 14 * u, h * 0.17, cx, h * 0.17)
      ..close();
    canvas.drawPath(pebble, bodyPaint);

    // --- Face: parallax a few px opposite to the tilt --------------------
    final double parallaxX = -tiltY * 30;
    final double parallaxY = -tiltX * 22;
    canvas.save();
    canvas.translate(parallaxX, parallaxY);

    final double eyeY = h * 0.51;
    final double eyeDX = 10 * u;
    final double eyeR =
        state == MascotState.listening ? 7.4 * u : 6.8 * u;
    // Thinking: pupils glance up. Otherwise pupils sit slightly low,
    // which reads as warm and friendly.
    final double pupilDY =
        state == MascotState.thinking ? -2.5 * u : 1.0 * u;

    if (state == MascotState.happy) {
      // Happy eyes: upward arcs.
      final Paint arcPaint = Paint()
        ..color = faceColor
        ..strokeWidth = 2.6 * u
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      for (final double dx in <double>[-eyeDX, eyeDX]) {
        canvas.drawArc(
          Rect.fromCircle(center: Offset(cx + dx, eyeY), radius: 5.5 * u),
          math.pi,
          math.pi,
          false,
          arcPaint,
        );
      }
    } else {
      // Big expressive eyes: white sclera, ink pupil, tiny highlight.
      // Squashed vertically while blinking (scaleY -> ~0.1).
      final double eyeScaleY = 1.0 - blinkAmount * 0.9;
      for (final double dx in <double>[-eyeDX, eyeDX]) {
        canvas.save();
        canvas.translate(cx + dx, eyeY);
        canvas.scale(1.0, eyeScaleY);
        // Sclera.
        canvas.drawCircle(Offset.zero, eyeR, facePaint);
        // Pupil.
        canvas.drawCircle(Offset(0, pupilDY), eyeR * 0.5, bodyPaint);
        // Highlight dot.
        canvas.drawCircle(
          Offset(eyeR * 0.22, -eyeR * 0.28 + pupilDY),
          eyeR * 0.18,
          facePaint,
        );
        canvas.restore();
      }
    }

    // Mouth.
    final double mouthY = h * 0.68;
    if (state == MascotState.speaking) {
      // Open mouth: small filled ellipse, height animated.
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx, mouthY + 1 * u),
          width: 9 * u,
          height: (5.0 + math.sin(speakTime * math.pi * 2) * 1.5) * u,
        ),
        facePaint,
      );
    } else if (state == MascotState.thinking) {
      // Small "o" mouth while thinking.
      canvas.drawCircle(Offset(cx, mouthY), 2.2 * u, facePaint);
    } else if (state == MascotState.happy) {
      // Big open smile.
      final Paint mouthPaint = Paint()
        ..color = faceColor
        ..strokeWidth = 2.6 * u
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, mouthY - 2 * u), radius: 8.5 * u),
        0.15 * math.pi,
        0.7 * math.pi,
        false,
        mouthPaint,
      );
    } else {
      // Small warm smile.
      final Paint mouthPaint = Paint()
        ..color = faceColor
        ..strokeWidth = 2.4 * u
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, mouthY - 3 * u), radius: 6.5 * u),
        0.2 * math.pi,
        0.6 * math.pi,
        false,
        mouthPaint,
      );
    }

    canvas.restore(); // end face parallax
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MascotPainter oldDelegate) {
    return state != oldDelegate.state ||
        breathScale != oldDelegate.breathScale ||
        sway != oldDelegate.sway ||
        blinkAmount != oldDelegate.blinkAmount ||
        jumpOffset != oldDelegate.jumpOffset ||
        waveAmount != oldDelegate.waveAmount ||
        tiltX != oldDelegate.tiltX ||
        tiltY != oldDelegate.tiltY ||
        speakTime != oldDelegate.speakTime ||
        isDark != oldDelegate.isDark;
  }
}

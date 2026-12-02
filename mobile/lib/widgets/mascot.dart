import 'dart:math' as math;

import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// Ino mascot — drawn entirely in code with CustomPainter (no image assets).
// Flat editorial style: ink body + amber details on paper.
// ---------------------------------------------------------------------------

// Light palette.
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

/// The mascot's current expression / activity.
enum MascotState { idle, listening, thinking, speaking, happy }

/// A friendly bean-shaped mascot named Ino, drawn entirely in code.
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
  late final AnimationController _dotsController;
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

    // Thinking thought-dots: continuous rise loop.
    _dotsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    // Speaking sound arcs: continuous pulse loop.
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
    _dotsController.dispose();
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
        _dotsController,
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
                  dotsTime: _dotsController.value,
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
    required this.dotsTime,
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
  final double dotsTime;
  final double speakTime;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double u = w / 72.0; // unit scale: designed on a 72x72 box

    // Theme-aware colours: ink body on light, paper body on dark.
    final Color bodyColor = isDark ? _kInkDark : _kInkLight;
    final Color faceColor = isDark ? _kInkLight : _kPaper;
    final Color accent = isDark ? _kAccentDark : _kAccentLight;
    final Color cheekColor = accent;

    final Paint bodyPaint = Paint()..color = bodyColor;
    final Paint facePaint = Paint()..color = faceColor;
    final Paint accentPaint = Paint()..color = accent;
    final Paint cheekPaint = Paint()
      ..color = cheekColor.withValues(alpha: 0.85);

    canvas.save();
    // Breathing scale + sway around the centre, then the tap jump.
    canvas.translate(w / 2, h / 2);
    canvas.scale(breathScale);
    canvas.rotate(sway * 0.4);
    canvas.translate(0, jumpOffset);
    canvas.translate(-w / 2, -h / 2);

    final double cx = w / 2;
    final double bodyTop = h * 0.22;
    final double bodyBottom = h * 0.90;
    final double bodyWidth = w * 0.74;
    final double bodyHeight = bodyBottom - bodyTop;

    // --- Antenna -----------------------------------------------------------
    final bool antennaRaised = state == MascotState.listening;
    final double antennaHeight = (antennaRaised ? 16.0 : 11.0) * u;
    final double antennaTopY = bodyTop - antennaHeight;
    final Paint antennaPaint = Paint()
      ..color = bodyColor
      ..strokeWidth = 2.5 * u
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(cx, bodyTop + 2 * u),
      Offset(cx, antennaTopY),
      antennaPaint,
    );
    // Small amber tip dot.
    canvas.drawCircle(Offset(cx, antennaTopY), 3.4 * u, accentPaint);

    // --- Feet --------------------------------------------------------------
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx - 13 * u, bodyBottom - 1 * u),
        width: 16 * u,
        height: 7 * u,
      ),
      bodyPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx + 13 * u, bodyBottom - 1 * u),
        width: 16 * u,
        height: 7 * u,
      ),
      bodyPaint,
    );

    // --- Arms (stroked lines, round caps) ---------------------------------
    final Paint armPaint = Paint()
      ..color = bodyColor
      ..strokeWidth = 4.5 * u
      ..strokeCap = StrokeCap.round;

    // Left arm: resting down, or raised near the face when thinking.
    final Offset leftStart = Offset(cx - bodyWidth / 2 + 2 * u, h * 0.56);
    final Offset leftEnd = state == MascotState.thinking
        ? Offset(cx - bodyWidth / 2 - 4 * u, h * 0.44)
        : Offset(cx - bodyWidth / 2 - 7 * u, h * 0.66);
    canvas.drawLine(leftStart, leftEnd, armPaint);

    // Right arm: waves when happy / tapped, otherwise rests down.
    final bool waving = state == MascotState.happy || waveAmount != 0;
    final Offset rightStart = Offset(cx + bodyWidth / 2 - 2 * u, h * 0.56);
    final Offset rightEnd = waving
        ? Offset(
            cx + bodyWidth / 2 + 8 * u,
            h * 0.38 + waveAmount * 5 * u,
          )
        : Offset(cx + bodyWidth / 2 + 7 * u, h * 0.66);
    canvas.drawLine(rightStart, rightEnd, armPaint);

    // --- Body: small rounded bean/blob -------------------------------------
    final RRect bodyRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(cx, bodyTop + bodyHeight / 2),
        width: bodyWidth,
        height: bodyHeight,
      ),
      Radius.circular(30 * u),
    );
    canvas.drawRRect(bodyRect, bodyPaint);

    // --- Face: parallax a few px opposite to the tilt ----------------------
    final double parallaxX = -tiltY * 30;
    final double parallaxY = -tiltX * 22;
    canvas.save();
    canvas.translate(parallaxX, parallaxY);

    final double eyeY = state == MascotState.thinking ? h * 0.46 : h * 0.50;
    final double eyeDX = 11 * u;
    final double eyeR = state == MascotState.listening ? 4.2 * u : 3.6 * u;

    // Slight forward lean when listening: shift the face down a touch.
    final double lean = state == MascotState.listening ? 2.0 * u : 0.0;

    if (state == MascotState.happy) {
      // Eyes as upward arcs.
      final Paint arcPaint = Paint()
        ..color = faceColor
        ..strokeWidth = 2.6 * u
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      for (final double dx in <double>[-eyeDX, eyeDX]) {
        canvas.drawArc(
          Rect.fromCircle(center: Offset(cx + dx, eyeY + lean), radius: 4.5 * u),
          math.pi,
          math.pi,
          false,
          arcPaint,
        );
      }
    } else {
      // Eyes: circles squashed vertically while blinking (scaleY -> ~0.1).
      final double eyeScaleY = 1.0 - blinkAmount * 0.9;
      for (final double dx in <double>[-eyeDX, eyeDX]) {
        canvas.save();
        canvas.translate(cx + dx, eyeY + lean);
        canvas.scale(1.0, eyeScaleY);
        canvas.drawCircle(Offset.zero, eyeR, facePaint);
        canvas.restore();
      }
    }

    // Amber cheeks (always, so the face reads on both themes).
    canvas.drawCircle(
      Offset(cx - 19 * u, h * 0.60 + lean),
      3.2 * u,
      cheekPaint,
    );
    canvas.drawCircle(
      Offset(cx + 19 * u, h * 0.60 + lean),
      3.2 * u,
      cheekPaint,
    );

    // Mouth.
    final Paint mouthPaint = Paint()
      ..color = faceColor
      ..strokeWidth = 2.4 * u
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final double mouthY = h * 0.63 + lean;
    if (state == MascotState.speaking) {
      // Open mouth: small filled ellipse.
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx, mouthY + 1 * u),
          width: 10 * u,
          height: 7 * u + math.sin(speakTime * math.pi * 2) * 1.5 * u,
        ),
        facePaint,
      );
    } else if (state == MascotState.happy) {
      // Big open smile.
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, mouthY - 2 * u), radius: 8 * u),
        0.15 * math.pi,
        0.7 * math.pi,
        false,
        mouthPaint,
      );
    } else {
      // Small smile.
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, mouthY - 3 * u), radius: 6 * u),
        0.2 * math.pi,
        0.6 * math.pi,
        false,
        mouthPaint,
      );
    }

    canvas.restore(); // end face parallax

    // --- Thinking: 3 small thought dots rising ----------------------------
    if (state == MascotState.thinking) {
      for (int i = 0; i < 3; i++) {
        final double phase = (dotsTime + i / 3.0) % 1.0;
        final double dotY = h * 0.30 - phase * 14 * u;
        final double dotX = cx + 20 * u + i * 2 * u;
        final double alpha = phase < 0.7 ? 0.9 : 0.9 * (1.0 - phase) / 0.3;
        canvas.drawCircle(
          Offset(dotX, dotY),
          (2.0 + i * 0.7) * u,
          // alpha is already in the 0.0 to 0.9 range by construction.
          Paint()..color = accent.withValues(alpha: alpha),
        );
      }
    }

    // --- Speaking: 2-3 animated sound arcs --------------------------------
    if (state == MascotState.speaking) {
      final Paint arcPaint = Paint()
        ..color = accent
        ..strokeWidth = 2.2 * u
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      for (int i = 0; i < 3; i++) {
        final double phase = (speakTime + i / 3.0) % 1.0;
        final double radius = (10.0 + phase * 10.0) * u;
        canvas.drawArc(
          Rect.fromCircle(
            center: Offset(cx + bodyWidth / 2 + 4 * u, h * 0.52),
            radius: radius,
          ),
          -0.9,
          1.8,
          false,
          arcPaint..color = accent.withValues(alpha: (1.0 - phase) * 0.9),
        );
      }
    }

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
        dotsTime != oldDelegate.dotsTime ||
        speakTime != oldDelegate.speakTime ||
        isDark != oldDelegate.isDark;
  }
}

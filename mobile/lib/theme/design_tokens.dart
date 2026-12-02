import 'package:flutter/material.dart';

/// Ino design tokens — the single source of truth for the visual language.
///
/// Direction: editorial and minimal, in the spirit of the Muse app —
/// soft neutral surfaces, hairline borders, one restrained accent,
/// generous whitespace. No gradients, no glow, no saturated color.
///
/// Color rule: warm paper background, near-black warm ink text, ONE
/// accent (refined amber) used sparingly — primary actions and tiny
/// highlights only. Everything else is ink, paper and hairlines.
class DesignTokens {
  DesignTokens._();

  // ------------------------------------------------------------------
  // Light theme — warm paper, ink, amber.
  // ------------------------------------------------------------------
  static const Color paper = Color(0xFFFAF7F1); // page background
  static const Color surface = Color(0xFFFFFFFF); // cards, sheets
  static const Color surfaceMuted = Color(0xFFF2EEE6); // quiet fills
  static const Color ink = Color(0xFF1C1917); // primary text / ink fills
  static const Color inkSecondary = Color(0xFF6E675F); // secondary text
  static const Color inkTertiary = Color(0xFFA39A8D); // captions, hints
  static const Color hairline = Color(0xFFE7E0D3); // 1px borders
  static const Color accent = Color(0xFFB07E2E); // refined amber
  static const Color accentInk = Color(0xFF8A5E14); // amber text on paper
  static const Color accentSoft = Color(0xFFF7EBD2); // amber tint fill
  static const Color onAccent = Color(0xFFFFFFFF); // text on amber
  static const Color onInk = Color(0xFFFAF7F1); // text on ink fills

  // ------------------------------------------------------------------
  // Dark theme — deep warm ink, never purple-tinted.
  // ------------------------------------------------------------------
  static const Color paperDark = Color(0xFF171310); // page background
  static const Color surfaceDark = Color(0xFF211C17); // cards, sheets
  static const Color surfaceMutedDark = Color(0xFF2C2620); // quiet fills
  static const Color inkDark = Color(0xFFF5F0E6); // primary text
  static const Color inkSecondaryDark = Color(0xFFB0A696); // secondary text
  static const Color inkTertiaryDark = Color(0xFF7E766B); // captions
  static const Color hairlineDark = Color(0xFF38312A); // 1px borders
  static const Color accentDark = Color(0xFFD9A441); // amber, lifted for dark
  static const Color accentSoftDark = Color(0xFF3A2C15); // amber tint fill
  static const Color onInkDark = Color(0xFF171310); // text on paper fills

  // ------------------------------------------------------------------
  // Semantic — muted, desaturated.
  // ------------------------------------------------------------------
  static const Color success = Color(0xFF5F7D5A);
  static const Color successDark = Color(0xFF8FAE8B);
  static const Color warning = Color(0xFFB07E2E);
  static const Color error = Color(0xFFB0512F);
  static const Color errorDark = Color(0xFFD08A6B);
  static const Color info = Color(0xFF64748B);

  // ------------------------------------------------------------------
  // Spacing — strict 4/8pt grid.
  // ------------------------------------------------------------------
  static const double space2 = 2;
  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space20 = 20;
  static const double space24 = 24;
  static const double space32 = 32;
  static const double space40 = 40;

  /// Standard page padding.
  static const EdgeInsets pagePadding =
      EdgeInsets.symmetric(horizontal: space16, vertical: space16);

  // ------------------------------------------------------------------
  // Radii — one restrained system.
  // ------------------------------------------------------------------
  static const double radiusSm = 8; // small chips, thumbs
  static const double radiusMd = 12; // inputs, small cards
  static const double radiusCard = 16; // cards, sheets
  static const double radiusInput = 24; // composer, search field
  static const double radiusPill = 999; // buttons, suggestion chips
  static const double radiusBubble = 18; // chat bubbles

  // ------------------------------------------------------------------
  // Elevation — almost flat. One subtle shadow token, floating
  // elements only (FAB, send button, dialogs).
  // ------------------------------------------------------------------
  static List<BoxShadow> get shadowFloat => const <BoxShadow>[
        BoxShadow(
          color: Color(0x141C1917),
          blurRadius: 16,
          offset: Offset(0, 4),
        ),
      ];

  static List<BoxShadow> get shadowFloatDark => const <BoxShadow>[
        BoxShadow(
          color: Color(0x40000000),
          blurRadius: 16,
          offset: Offset(0, 4),
        ),
      ];

  // ------------------------------------------------------------------
  // Typography — platform system font (no network fonts), tight
  // letter-spacing on headings, generous line height on body.
  // ------------------------------------------------------------------
  static const String? fontFamily = null; // system font stack

  static const TextStyle display = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.15,
  );
  static const TextStyle headline = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.2,
  );
  static const TextStyle titleLarge = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.25,
    height: 1.25,
  );
  static const TextStyle titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
    height: 1.35,
  );
  static const TextStyle titleSmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.05,
    height: 1.35,
  );
  static const TextStyle body = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.5,
  );
  static const TextStyle bodySmall = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.45,
  );
  static const TextStyle caption = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.4,
    height: 1.3,
  );
  static const TextStyle label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 1.3,
  );

  // ------------------------------------------------------------------
  // Motion — short, calm, consistent.
  // ------------------------------------------------------------------
  static const Duration durationFast = Duration(milliseconds: 150);
  static const Duration durationNormal = Duration(milliseconds: 250);
  static const Duration durationSlow = Duration(milliseconds: 350);
  static const Curve curveStandard = Curves.easeOutCubic;
  static const Curve curveSpring = Curves.elasticOut;
}

/// Bubble radii shared by [MessageBubble] and [TypingIndicator].
class BubbleStyle {
  BubbleStyle._();

  /// User (right-aligned) bubble: square corner at the tail.
  static const BorderRadius user = BorderRadius.only(
    topLeft: Radius.circular(DesignTokens.radiusBubble),
    topRight: Radius.circular(DesignTokens.radiusBubble),
    bottomLeft: Radius.circular(DesignTokens.radiusBubble),
    bottomRight: Radius.circular(DesignTokens.space4),
  );

  /// Agent (left-aligned) bubble: square corner at the tail.
  static const BorderRadius agent = BorderRadius.only(
    topLeft: Radius.circular(DesignTokens.space4),
    topRight: Radius.circular(DesignTokens.radiusBubble),
    bottomLeft: Radius.circular(DesignTokens.radiusBubble),
    bottomRight: Radius.circular(DesignTokens.radiusBubble),
  );
}

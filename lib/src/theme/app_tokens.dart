import 'package:flutter/material.dart';

/// Shared v9 design tokens (colours, spacing, radii, tap targets).
class AppTokens {
  AppTokens._();

  // Neutrals & Rail
  static const Color navy = Color(0xFF0F2B3A);
  static const Color navyTile = Color(0xFF16394C);
  static const Color navyHover = Color(0xFF1D4A60);
  static const Color navyBorder = Color(0xFF27546B);
  static const Color navyDeep = Color(0xFF0B2230);
  static const Color railSubText = Color(0xFF9FD0B4);
  static const Color railMuted = Color(0xFFD3E3EC);

  // Surfaces & Typography
  static const Color canvas = Color(0xFFF6F8FB);
  static const Color canvasAlt = Color(0xFFEEF1F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceSubtle = Color(0xFFF7F9FB);
  static const Color inputFill = Color(0xFFF4F8F6);
  static const Color ink = Color(0xFF1A2433);
  static const Color inkStrong = Color(0xFF111827);
  static const Color inkDark = Color(0xFF0F2B3A);
  static const Color muted = Color(0xFF5B6776);
  static const Color mutedAlt = Color(0xFF667085);
  static const Color border = Color(0xFFDDE3EA);
  static const Color loginBorder = Color(0xFFDBE3DE);
  static const Color dividerLight = Color(0xFFEDF0F4);
  static const Color splitterTrack = Color(0xFFE6EAF0);

  // Semantic / Status Colours
  static const Color amber = Color(0xFFF59E0B);
  static const Color amberBg = Color(0xFFFEF3C7);
  static const Color amberText = Color(0xFF92400E);
  static const Color amberDark = Color(0xFFB45309);

  static const Color green = Color(0xFF16A34A);
  static const Color greenBg = Color(0xFFDCFCE7);
  static const Color greenBgSoft = Color(0xFFF0FDF4);
  static const Color greenText = Color(0xFF166534);

  static const Color rose = Color(0xFFE11D48);
  static const Color roseDark = Color(0xFFBE123C);
  static const Color roseBg = Color(0xFFFFE4E6);
  static const Color roseBgSoft = Color(0xFFFFF1F2);
  static const Color roseText = Color(0xFF9F1239);

  static const Color blue = Color(0xFF0369A1);
  static const Color blueBg = Color(0xFFE0F2FE);
  static const Color blueText = Color(0xFF075985);

  static const Color purple = Color(0xFF6D28D9);
  static const Color purpleBg = Color(0xFFEDE9FE);
  static const Color purpleText = Color(0xFF5B21B6);

  // KDS Column Tints
  static const Color kdsNewBg = Color(0xFFF0F7FF);
  static const Color kdsNewBorder = Color(0xFFCFE3F7);
  static const Color kdsNewAccent = Color(0xFF3B82F6);

  static const Color kdsCookBg = Color(0xFFFFF6EE);
  static const Color kdsCookBorder = Color(0xFFF6DCC3);
  static const Color kdsCookAccent = Color(0xFFF97316);

  static const Color kdsReadyBg = Color(0xFFEFFBF4);
  static const Color kdsReadyBorder = Color(0xFFC7ECD6);
  static const Color kdsReadyAccent = Color(0xFF10B981);

  // Menu Tile Pastel Palette (6 categories rotating)
  static const List<Color> tilePastels = [
    Color(0xFFD7F3DF),
    Color(0xFFDFF1FB),
    Color(0xFFFDE4EA),
    Color(0xFFE2E8F0),
    Color(0xFFFFF3C9),
    Color(0xFFECE6FA),
  ];

  // Spacing Scale
  static const double s4 = 4.0;
  static const double s8 = 8.0;
  static const double s10 = 10.0;
  static const double s12 = 12.0;
  static const double s14 = 14.0;
  static const double s16 = 16.0;
  static const double s20 = 20.0;
  static const double s24 = 24.0;

  // Radii
  static const double radiusSm = 8.0;
  static const double radiusControl = 12.0;
  static const double radiusCard = 14.0;
  static const double radiusPanel = 16.0;
  static const double radiusCardLg = 18.0;
  static const double radiusRecord = 20.0;
  static const double radiusAuthCard = 24.0;
  static const double radiusPill = 999.0;

  // Controls
  static const double minTapTarget = 44.0;
  static const double inputHeight = 46.0;
  static const double buttonHeight = 46.0;

  // Accent Derivation Helpers (matches CSS color-mix)
  static Color tint(Color accent, [double whiteRatio = 0.88]) {
    return Color.lerp(accent, Colors.white, whiteRatio) ?? accent;
  }

  static Color softBorder(Color accent, [double whiteRatio = 0.72]) {
    return Color.lerp(accent, Colors.white, whiteRatio) ?? accent;
  }

  static Color darkShade(Color accent, [double blackRatio = 0.45]) {
    return Color.lerp(accent, Colors.black, blackRatio) ?? accent;
  }
}

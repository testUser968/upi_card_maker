import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Premium palette — royal indigo + saffron accent
  static const Color primary = Color(0xFF3730A3);
  static const Color primaryLight = Color(0xFF6366F1);
  static const Color primaryDark = Color(0xFF312E81);
  static const Color secondary = Color(0xFFF59E0B);
  static const Color accent = Color(0xFFFF6B35);
  static const Color background = Color(0xFFF4F6FB);
  static const Color backgroundGradientEnd = Color(0xFFE8ECF4);
  static const Color surface = Colors.white;
  static const Color surfaceElevated = Color(0xFFFAFBFE);
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textOnPrimary = Colors.white;
  static const Color error = Color(0xFFDC2626);
  static const Color success = Color(0xFF16A34A);
  static const Color divider = Color(0xFFE2E8F0);
  static const Color watermark = Color(0x66000000);
  static const Color cardShadow = Color(0x1A3730A3);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, accent],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [background, backgroundGradientEnd],
  );

  static const List<Color> presetPrimaryColors = [
    Color(0xFF3730A3),
    Color(0xFF1D4ED8),
    Color(0xFF7C3AED),
    Color(0xFF0F766E),
    Color(0xFFBE123C),
    Color(0xFF1E293B),
    Color(0xFF0369A1),
    Color(0xFF4D7C0F),
  ];

  static const List<Color> presetSecondaryColors = [
    Color(0xFFF59E0B),
    Color(0xFFFF6B35),
    Color(0xFF22D3EE),
    Color(0xFFA78BFA),
    Color(0xFFF472B6),
    Color(0xFF34D399),
    Color(0xFF60A5FA),
    Color(0xFFFBBF24),
  ];

  static const double radiusSm = 10;
  static const double radiusMd = 14;
  static const double radiusLg = 20;
  static const double radiusXl = 24;

  static List<BoxShadow> cardShadowList = [
    BoxShadow(
      color: cardShadow,
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];
}

import 'package:flutter/material.dart';

/// Shared decorations for glassmorphism, depth, and premium surfaces.
class AppDecorations {
  AppDecorations._();

  static BorderRadius radius(double r) => BorderRadius.circular(r);

  static List<BoxShadow> depth3D(Color base, {double elevation = 16}) => [
        BoxShadow(
          color: base.withValues(alpha: 0.28),
          blurRadius: elevation,
          offset: Offset(0, elevation * 0.55),
        ),
        BoxShadow(
          color: Colors.white.withValues(alpha: 0.65),
          blurRadius: 6,
          offset: const Offset(-3, -3),
        ),
      ];

  static List<BoxShadow> floatingShadow(Color base) => [
        BoxShadow(
          color: base.withValues(alpha: 0.22),
          blurRadius: 28,
          spreadRadius: -4,
          offset: const Offset(0, 14),
        ),
      ];

  static BoxDecoration glass({
    Color tint = Colors.white,
    double opacity = 0.14,
    double radius = 20,
    Color borderColor = Colors.white,
    double borderOpacity = 0.28,
  }) =>
      BoxDecoration(
        color: tint.withValues(alpha: opacity),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor.withValues(alpha: borderOpacity)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      );

  static BoxDecoration neumorphicSurface({
    required Color base,
    double radius = 18,
  }) =>
      BoxDecoration(
        color: base,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(4, 4),
          ),
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.9),
            blurRadius: 12,
            offset: const Offset(-4, -4),
          ),
        ],
      );
}

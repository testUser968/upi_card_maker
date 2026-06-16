import 'package:flutter/material.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';

/// Premium glass/3D card used across the app.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? color;
  final bool glass;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.color,
    this.glass = true,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppColors.radiusLg);
    final baseColor = color ?? AppColors.surfaceElevated;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          decoration: BoxDecoration(
            color: glass ? baseColor.withValues(alpha: 0.78) : baseColor,
            borderRadius: radius,
            border: Border.all(color: Colors.white.withValues(alpha: 0.55), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.65),
                blurRadius: 10,
                offset: const Offset(-6, -6),
              ),
            ],
            gradient: glass
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withValues(alpha: 0.52),
                      baseColor.withValues(alpha: 0.82),
                    ],
                  )
                : null,
          ),
          child: Padding(
            padding: padding ?? const EdgeInsets.all(16),
            child: child,
          ),
        ),
      ),
    );
  }
}

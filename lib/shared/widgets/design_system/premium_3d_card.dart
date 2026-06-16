import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/shared/widgets/design_system/app_decorations.dart';

class Premium3DCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? accentColor;
  final VoidCallback? onTap;
  final int animateIndex;

  const Premium3DCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.accentColor,
    this.onTap,
    this.animateIndex = 0,
  });

  @override
  Widget build(BuildContext context) {
    final color = accentColor ?? AppColors.primary;
    final card = Material(
      color: AppColors.surface,
      elevation: 0,
      borderRadius: BorderRadius.circular(AppColors.radiusXl),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppColors.radiusXl),
            border: Border.all(color: Colors.white.withValues(alpha: 0.6)),
            boxShadow: AppDecorations.depth3D(color),
          ),
          padding: padding,
          child: child,
        ),
      ),
    );

    return card
        .animate(delay: (45 * animateIndex).ms)
        .fadeIn(duration: 380.ms, curve: Curves.easeOutCubic)
        .slideY(begin: 0.08, end: 0, duration: 380.ms, curve: Curves.easeOutCubic);
  }
}

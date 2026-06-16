import 'package:flutter/material.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';

class DesignPreviewFrame extends StatelessWidget {
  final Widget child;
  final double? maxHeight;
  final bool showZoomHint;

  const DesignPreviewFrame({
    super.key,
    required this.child,
    this.maxHeight,
    this.showZoomHint = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          constraints: BoxConstraints(maxHeight: maxHeight ?? MediaQuery.of(context).size.height * 0.5),
          decoration: BoxDecoration(
            color: AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(AppColors.radiusXl),
            border: Border.all(color: AppColors.divider),
            boxShadow: AppColors.cardShadowList,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppColors.radiusXl),
            child: InteractiveViewer(
              minScale: 0.5,
              maxScale: 3.0,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: child,
                ),
              ),
            ),
          ),
        ),
        if (showZoomHint) ...[
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.pinch_outlined, size: 14, color: AppColors.textSecondary.withValues(alpha: 0.7)),
              const SizedBox(width: 4),
              Text('Pinch to zoom', style: TextStyle(fontSize: 11, color: AppColors.textSecondary.withValues(alpha: 0.7))),
            ],
          ),
        ],
      ],
    );
  }
}

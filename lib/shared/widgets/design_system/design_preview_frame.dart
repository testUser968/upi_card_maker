import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';
import 'package:upi_card_maker/shared/widgets/design_system/app_decorations.dart';
import 'package:upi_card_maker/shared/widgets/design_system/premium_badge.dart';

/// Overflow-safe preview frame with 3D glass border and scroll for large exports.
class DesignPreviewFrame extends StatelessWidget {
  final Widget child;
  final double? aspectRatio;
  final bool showZoomHint;
  final String? heroTag;

  const DesignPreviewFrame({
    super.key,
    required this.child,
    this.aspectRatio,
    this.showZoomHint = true,
    this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxW = constraints.maxWidth.isFinite ? constraints.maxWidth : MediaQuery.sizeOf(context).width - 32;

        Widget preview = Container(
          width: maxW,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppColors.radiusXl),
            border: Border.all(color: Colors.white.withValues(alpha: 0.55), width: 1.2),
            boxShadow: AppDecorations.depth3D(AppColors.primary, elevation: 18),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppColors.radiusXl - 1),
            child: ColoredBox(
              color: AppColors.surfaceElevated.withValues(alpha: 0.85),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  child: InteractiveViewer(
                    minScale: 0.4,
                    maxScale: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );

        if (heroTag != null) {
          preview = Hero(tag: heroTag!, child: preview);
        }

        if (aspectRatio != null) {
          preview = AspectRatio(aspectRatio: aspectRatio!, child: preview);
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            preview,
            if (showZoomHint) ...[
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.pinch_outlined, size: 13, color: AppColors.textSecondary.withValues(alpha: 0.75)),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      'Pinch or scroll to preview • Export keeps full quality',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 10.5, color: AppColors.textSecondary.withValues(alpha: 0.75)),
                    ),
                  ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Display aspect ratio helper for poster/card screen previews.
class PreviewAspectWrapper extends StatelessWidget {
  final Widget child;
  final double aspectRatio;

  const PreviewAspectWrapper({
    super.key,
    required this.child,
    required this.aspectRatio,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: constraints.maxWidth),
            child: AspectRatio(
              aspectRatio: aspectRatio,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppColors.radiusLg),
                child: FittedBox(
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

double posterAspectRatio(String posterSize) {
  switch (posterSize) {
    case 'square':
      return 1;
    case 'a4':
      return 0.707;
    default:
      return 3 / 4;
  }
}

double cardAspectRatio(String layout) {
  return layout == 'horizontal' ? 1.75 : 0.57;
}

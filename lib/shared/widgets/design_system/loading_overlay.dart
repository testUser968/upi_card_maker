import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/services/export_service.dart';

class LoadingOverlay extends StatelessWidget {
  final Widget child;
  final String? message;

  const LoadingOverlay({super.key, required this.child, this.message});

  @override
  Widget build(BuildContext context) {
    final export = Get.find<ExportService>();
    return Stack(
      children: [
        child,
        Obx(() {
          if (!export.isExporting.value) return const SizedBox.shrink();
          return Positioned.fill(
            child: Container(
              color: Colors.black.withValues(alpha: 0.42),
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 40),
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppColors.radiusLg),
                    boxShadow: AppColors.cardShadowList,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(
                        width: 36,
                        height: 36,
                        child: CircularProgressIndicator(strokeWidth: 3, color: AppColors.primary),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        message ?? AppStrings.exporting,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ).animate().fadeIn().scale(begin: const Offset(0.9, 0.9)),
              ),
            ),
          );
        }),
      ],
    );
  }
}

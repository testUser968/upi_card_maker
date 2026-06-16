import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/services/export_service.dart';

class AppLoadingOverlay extends StatelessWidget {
  final Widget child;
  final String? message;

  const AppLoadingOverlay({super.key, required this.child, this.message});

  @override
  Widget build(BuildContext context) {
    final export = Get.find<ExportService>();
    return Stack(
      children: [
        child,
        Obx(() {
          if (!export.isExporting.value) return const SizedBox.shrink();
          return Container(
            color: Colors.black.withValues(alpha: 0.4),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppColors.radiusLg),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(color: AppColors.primary),
                    const SizedBox(height: 16),
                    Text(message ?? AppStrings.exporting, style: const TextStyle(fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

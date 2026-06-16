import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/features/preview_export/design_preview_controller.dart';
import 'package:upi_card_maker/shared/widgets/common_app_bar.dart';
import 'package:upi_card_maker/shared/widgets/export_bottom_bar.dart';
import 'package:upi_card_maker/shared/widgets/premium_background.dart';

class DesignPreviewView extends GetView<DesignPreviewController> {
  const DesignPreviewView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(title: controller.design.title),
      body: PremiumBackground(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: _preview(),
                ),
              ),
            ),
            ExportBottomBar(
              onSave: controller.exportAgain,
              onShare: controller.share,
              onExportPng: controller.exportAgain,
              onExportPdf: controller.exportAgain,
              onPrint: controller.printDesign,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.small(
        backgroundColor: AppColors.error,
        onPressed: controller.deleteDesign,
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
    );
  }

  Widget _preview() {
    final path = controller.previewPath;
    if (path == null || !File(path).existsSync()) {
      return const Icon(Icons.broken_image, size: 64, color: AppColors.textSecondary);
    }
    if (path.endsWith('.pdf')) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.picture_as_pdf, size: 80, color: AppColors.primary),
          const SizedBox(height: 12),
          Text(controller.design.title),
          const Text('PDF file — use Share or Print', style: TextStyle(color: AppColors.textSecondary)),
        ],
      );
    }
    return InteractiveViewer(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppColors.radiusLg),
        child: Image.file(File(path), fit: BoxFit.contain),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/shared/widgets/app_button.dart';

class ExportActionButtons extends StatelessWidget {
  final VoidCallback onSave;
  final VoidCallback onShare;
  final VoidCallback onExportPng;
  final VoidCallback onExportPdf;
  final bool isLoading;

  const ExportActionButtons({
    super.key,
    required this.onSave,
    required this.onShare,
    required this.onExportPng,
    required this.onExportPdf,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        AppButton(label: AppStrings.save, icon: Icons.save, onPressed: onSave, isLoading: isLoading),
        AppButton(label: AppStrings.share, icon: Icons.share, onPressed: onShare, isOutlined: true),
        AppButton(label: AppStrings.exportPng, icon: Icons.image, onPressed: onExportPng, isOutlined: true),
        AppButton(label: AppStrings.exportPdf, icon: Icons.picture_as_pdf, onPressed: onExportPdf, isOutlined: true),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/shared/widgets/design_system/export_action_button.dart';

class AppBottomActionBar extends StatelessWidget {
  final VoidCallback onSave;
  final VoidCallback onShare;
  final VoidCallback onExportPng;
  final VoidCallback onExportPdf;
  final VoidCallback? onPrint;
  final bool isLoading;

  const AppBottomActionBar({
    super.key,
    required this.onSave,
    required this.onShare,
    required this.onExportPng,
    required this.onExportPdf,
    this.onPrint,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Container(
      padding: EdgeInsets.fromLTRB(12, 10, 12, bottom + 10),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.95),
        border: Border(top: BorderSide(color: AppColors.divider.withValues(alpha: 0.8))),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: isLoading
          ? const SizedBox(
              height: 52,
              child: Center(child: CircularProgressIndicator(strokeWidth: 2.5)),
            )
          : Row(
              children: [
                Expanded(child: ExportActionButton(icon: Icons.save_outlined, label: AppStrings.save, onTap: onSave, color: AppColors.primary)),
                Expanded(child: ExportActionButton(icon: Icons.share_outlined, label: AppStrings.share, onTap: onShare, color: AppColors.primaryLight)),
                Expanded(child: ExportActionButton(icon: Icons.image_outlined, label: 'PNG', onTap: onExportPng, color: AppColors.accent)),
                Expanded(child: ExportActionButton(icon: Icons.picture_as_pdf_outlined, label: 'PDF', onTap: onExportPdf, color: AppColors.secondary)),
                if (onPrint != null)
                  Expanded(child: ExportActionButton(icon: Icons.print_outlined, label: AppStrings.print, onTap: onPrint!, color: AppColors.textPrimary)),
              ],
            ),
    );
  }
}

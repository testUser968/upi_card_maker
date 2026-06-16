import 'package:flutter/material.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';

class ExportBottomBar extends StatelessWidget {
  final VoidCallback onSave;
  final VoidCallback onShare;
  final VoidCallback onExportPng;
  final VoidCallback onExportPdf;
  final VoidCallback? onPrint;
  final bool isLoading;

  const ExportBottomBar({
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
    return Container(
      padding: EdgeInsets.fromLTRB(16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 12, offset: const Offset(0, -4)),
        ],
      ),
      child: isLoading
          ? const Center(child: Padding(padding: EdgeInsets.all(12), child: CircularProgressIndicator()))
          : Row(
              children: [
                _btn(Icons.save_outlined, AppStrings.save, onSave, AppColors.primary),
                _btn(Icons.share_outlined, AppStrings.share, onShare, AppColors.primaryLight),
                _btn(Icons.image_outlined, 'PNG', onExportPng, AppColors.accent),
                _btn(Icons.picture_as_pdf_outlined, 'PDF', onExportPdf, AppColors.secondary),
                if (onPrint != null)
                  _btn(Icons.print_outlined, AppStrings.print, onPrint!, AppColors.textPrimary),
              ],
            ),
    );
  }

  Widget _btn(IconData icon, String label, VoidCallback onTap, Color color) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: Material(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 20, color: color),
                  const SizedBox(height: 4),
                  Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: color)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

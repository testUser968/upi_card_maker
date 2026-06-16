import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';

class ColorPickerTile extends StatelessWidget {
  final String label;
  final Color selectedColor;
  final ValueChanged<Color> onColorSelected;
  final List<Color>? colors;

  const ColorPickerTile({
    super.key,
    required this.label,
    required this.selectedColor,
    required this.onColorSelected,
    this.colors,
  });

  @override
  Widget build(BuildContext context) {
    final storage = Get.find<StorageService>();
    final recent = storage.getRecentColors().map((c) => Color(c)).toList();
    final palette = colors ?? AppColors.presetPrimaryColors;
    final allColors = <Color>{...recent, ...palette}.toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        if (recent.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text('Recent', style: TextStyle(fontSize: 11, color: AppColors.textSecondary.withValues(alpha: 0.85))),
          ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: allColors.map((color) {
            final isSelected = color.toARGB32() == selectedColor.toARGB32();
            return GestureDetector(
              onTap: () {
                storage.addRecentColor(color.toARGB32());
                onColorSelected(color);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? AppColors.textPrimary : Colors.transparent,
                    width: 2.5,
                  ),
                  boxShadow: isSelected
                      ? [BoxShadow(color: color.withValues(alpha: 0.45), blurRadius: 10)]
                      : null,
                ),
                child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 18) : null,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

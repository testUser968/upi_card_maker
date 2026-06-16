import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/ads/banner_ad_widget.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/features/business_card/business_card_controller.dart';
import 'package:upi_card_maker/features/preview_export/widgets/design_capture_wrapper.dart';
import 'package:upi_card_maker/features/preview_export/widgets/design_widgets.dart';
import 'package:upi_card_maker/shared/widgets/app_loading_overlay.dart';
import 'package:upi_card_maker/shared/widgets/color_picker_tile.dart';
import 'package:upi_card_maker/shared/widgets/common_app_bar.dart';
import 'package:upi_card_maker/shared/widgets/design_preview_frame.dart';
import 'package:upi_card_maker/shared/widgets/export_bottom_bar.dart';
import 'package:upi_card_maker/shared/widgets/premium_background.dart';

class BusinessCardView extends GetView<BusinessCardController> {
  const BusinessCardView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLoadingOverlay(
      child: Scaffold(
        appBar: const CommonAppBar(title: 'Business Card'),
        body: PremiumBackground(
          child: GetBuilder<BusinessCardController>(
            builder: (ctrl) {
              final profile = ctrl.businessRepo.profile.value;
              if (profile == null) {
                return const Center(child: Text('Please set up business profile first'));
              }
              return Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        Row(children: [
                          ChoiceChip(label: const Text('Horizontal'), selected: ctrl.settings.layoutStyle == AppConstants.cardLayoutHorizontal, onSelected: (_) => ctrl.updateSettings(ctrl.settings.copyWith(layoutStyle: AppConstants.cardLayoutHorizontal))),
                          const SizedBox(width: 8),
                          ChoiceChip(label: const Text('Vertical'), selected: ctrl.settings.layoutStyle == AppConstants.cardLayoutVertical, onSelected: (_) => ctrl.updateSettings(ctrl.settings.copyWith(layoutStyle: AppConstants.cardLayoutVertical))),
                        ]),
                        ColorPickerTile(label: 'Primary Color', selectedColor: ctrl.settings.primary, onColorSelected: (c) => ctrl.updateSettings(ctrl.settings.copyWith(primaryColor: c.toARGB32()))),
                        SwitchListTile(title: const Text('Show UPI QR'), value: ctrl.settings.showUpiQr, onChanged: (v) => ctrl.updateSettings(ctrl.settings.copyWith(showUpiQr: v)), contentPadding: EdgeInsets.zero),
                        SwitchListTile(title: const Text('Show WhatsApp QR'), value: ctrl.settings.showWhatsappQr, onChanged: (v) => ctrl.updateSettings(ctrl.settings.copyWith(showWhatsappQr: v)), contentPadding: EdgeInsets.zero),
                        SwitchListTile(title: const Text('Show Logo'), value: ctrl.settings.showLogo, onChanged: (v) => ctrl.updateSettings(ctrl.settings.copyWith(showLogo: v)), contentPadding: EdgeInsets.zero),
                        SwitchListTile(title: const Text('Show Address'), value: ctrl.settings.showAddress, onChanged: (v) => ctrl.updateSettings(ctrl.settings.copyWith(showAddress: v)), contentPadding: EdgeInsets.zero),
                        DesignPreviewFrame(
                          child: DesignCaptureWrapper(
                            child: BusinessCardWidget(
                              profile: profile,
                              settings: ctrl.settings,
                              upiUri: ctrl.upiUri,
                              whatsappUri: ctrl.whatsappUri,
                              showWatermark: shouldShowWatermark,
                            ),
                          ),
                        ).animate().fadeIn(),
                        const Center(child: BannerAdWidget()),
                      ],
                    ),
                  ),
                  ExportBottomBar(onSave: ctrl.saveDesign, onShare: ctrl.shareDesign, onExportPng: ctrl.exportPng, onExportPdf: ctrl.exportPdf),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

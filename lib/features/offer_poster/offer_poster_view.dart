import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/ads/banner_ad_widget.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/features/offer_poster/offer_poster_controller.dart';
import 'package:upi_card_maker/features/preview_export/widgets/design_capture_wrapper.dart';
import 'package:upi_card_maker/features/preview_export/widgets/design_widgets.dart';
import 'package:upi_card_maker/shared/widgets/app_loading_overlay.dart';
import 'package:upi_card_maker/shared/widgets/app_text_field.dart';
import 'package:upi_card_maker/shared/widgets/color_picker_tile.dart';
import 'package:upi_card_maker/shared/widgets/common_app_bar.dart';
import 'package:upi_card_maker/shared/widgets/design_preview_frame.dart';
import 'package:upi_card_maker/shared/widgets/export_bottom_bar.dart';
import 'package:upi_card_maker/shared/widgets/premium_background.dart';

class OfferPosterView extends GetView<OfferPosterController> {
  const OfferPosterView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLoadingOverlay(
      child: Scaffold(
        appBar: const CommonAppBar(title: 'Offer Poster'),
        body: PremiumBackground(
          child: GetBuilder<OfferPosterController>(
            builder: (ctrl) {
              final profile = ctrl.businessRepo.profile.value;
              return Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        AppTextField(controller: ctrl.titleCtrl, label: 'Offer Title', prefixIcon: Icons.local_offer),
                        AppTextField(controller: ctrl.subtitleCtrl, label: 'Subtitle', prefixIcon: Icons.subtitles),
                        AppTextField(controller: ctrl.discountCtrl, label: 'Discount Text (optional)', prefixIcon: Icons.percent),
                        AppTextField(controller: ctrl.validityCtrl, label: 'Valid Until (optional)', prefixIcon: Icons.event),
                        AppTextField(controller: ctrl.ctaCtrl, label: 'Call to Action', prefixIcon: Icons.campaign),
                        Obx(() => Row(children: [
                              ChoiceChip(label: const Text('Festival'), selected: ctrl.layoutStyle.value == AppConstants.offerStyleFestival, onSelected: (_) { ctrl.layoutStyle.value = AppConstants.offerStyleFestival; ctrl.updatePreview(); }),
                              const SizedBox(width: 8),
                              ChoiceChip(label: const Text('Minimal'), selected: ctrl.layoutStyle.value == AppConstants.offerStyleMinimal, onSelected: (_) { ctrl.layoutStyle.value = AppConstants.offerStyleMinimal; ctrl.updatePreview(); }),
                            ])),
                        Obx(() => SwitchListTile(title: const Text('Include UPI QR'), value: ctrl.includeUpiQr.value, onChanged: (v) { ctrl.includeUpiQr.value = v; ctrl.updatePreview(); })),
                        Obx(() => SwitchListTile(title: const Text('Include WhatsApp QR'), value: ctrl.includeWhatsappQr.value, onChanged: (v) { ctrl.includeWhatsappQr.value = v; ctrl.updatePreview(); })),
                        Obx(() => ColorPickerTile(label: 'Primary Color', selectedColor: ctrl.primaryColor.value, onColorSelected: (c) { ctrl.primaryColor.value = c; ctrl.updatePreview(); })),
                        DesignPreviewFrame(
                          child: DesignCaptureWrapper(
                            child: OfferPosterWidget(
                              title: ctrl.titleCtrl.text,
                              subtitle: ctrl.subtitleCtrl.text,
                              discount: ctrl.discountCtrl.text.isEmpty ? null : ctrl.discountCtrl.text,
                              validity: ctrl.validityCtrl.text.isEmpty ? null : ctrl.validityCtrl.text,
                              cta: ctrl.ctaCtrl.text,
                              primaryColor: ctrl.primaryColor.value,
                              secondaryColor: ctrl.primaryColor.value.withValues(alpha: 0.7),
                              upiUri: ctrl.upiUri,
                              whatsappUri: ctrl.whatsappUri,
                              businessName: profile?.businessName ?? 'My Business',
                              showWatermark: shouldShowWatermark,
                              layoutStyle: ctrl.layoutStyle.value,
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

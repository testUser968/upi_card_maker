import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/ads/banner_ad_widget.dart';
import 'package:upi_card_maker/features/preview_export/widgets/design_capture_wrapper.dart';
import 'package:upi_card_maker/features/preview_export/widgets/design_widgets.dart';
import 'package:upi_card_maker/features/whatsapp_qr/whatsapp_qr_controller.dart';
import 'package:upi_card_maker/shared/widgets/app_loading_overlay.dart';
import 'package:upi_card_maker/shared/widgets/app_text_field.dart';
import 'package:upi_card_maker/shared/widgets/common_app_bar.dart';
import 'package:upi_card_maker/shared/widgets/design_preview_frame.dart';
import 'package:upi_card_maker/shared/widgets/export_bottom_bar.dart';
import 'package:upi_card_maker/shared/widgets/premium_background.dart';

class WhatsappQrView extends GetView<WhatsappQrController> {
  const WhatsappQrView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLoadingOverlay(
      child: Scaffold(
        appBar: const CommonAppBar(title: 'WhatsApp QR'),
        body: PremiumBackground(
          child: GetBuilder<WhatsappQrController>(
            builder: (ctrl) {
              final profile = ctrl.businessRepo.profile.value;
              return Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        AppTextField(controller: ctrl.phoneCtrl, label: 'WhatsApp Number', prefixIcon: Icons.chat, keyboardType: TextInputType.phone),
                        DesignPreviewFrame(
                          child: DesignCaptureWrapper(
                            child: WhatsAppQrPosterWidget(
                              businessName: profile?.businessName ?? 'Business',
                              phoneNumber: ctrl.phoneCtrl.text.isEmpty ? '9999999999' : ctrl.phoneCtrl.text,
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

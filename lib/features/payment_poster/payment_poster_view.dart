import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/ads/banner_ad_widget.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/features/payment_poster/payment_poster_controller.dart';
import 'package:upi_card_maker/features/preview_export/widgets/design_capture_wrapper.dart';
import 'package:upi_card_maker/features/preview_export/widgets/design_widgets.dart';
import 'package:upi_card_maker/shared/widgets/app_loading_overlay.dart';
import 'package:upi_card_maker/shared/widgets/common_app_bar.dart';
import 'package:upi_card_maker/shared/widgets/design_preview_frame.dart';
import 'package:upi_card_maker/shared/widgets/export_bottom_bar.dart';
import 'package:upi_card_maker/shared/widgets/premium_background.dart';

class PaymentPosterView extends GetView<PaymentPosterController> {
  const PaymentPosterView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLoadingOverlay(
      child: Scaffold(
        appBar: CommonAppBar(
          title: 'Payment Poster',
          actions: [
            IconButton(icon: const Icon(Icons.tune), onPressed: controller.showCustomizeSheet),
          ],
        ),
        body: PremiumBackground(
          child: GetBuilder<PaymentPosterController>(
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
                        DesignPreviewFrame(
                          child: DesignCaptureWrapper(
                            child: PaymentPosterWidget(
                              profile: profile,
                              settings: ctrl.settings,
                              upiUri: ctrl.upiUri,
                              showWatermark: shouldShowWatermark,
                            ),
                          ),
                        ).animate().fadeIn(duration: 400.ms),
                        const SizedBox(height: 16),
                        Center(
                          child: OutlinedButton.icon(
                            onPressed: ctrl.showCustomizeSheet,
                            icon: const Icon(Icons.palette_outlined),
                            label: const Text(AppStrings.customize),
                          ),
                        ),
                        const Center(child: BannerAdWidget()),
                      ],
                    ),
                  ),
                  ExportBottomBar(
                    onSave: ctrl.saveDesign,
                    onShare: ctrl.shareDesign,
                    onExportPng: ctrl.exportPng,
                    onExportPdf: ctrl.exportPdf,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

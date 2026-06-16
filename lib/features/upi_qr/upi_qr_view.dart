import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/ads/banner_ad_widget.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/utils/validators.dart';
import 'package:upi_card_maker/features/preview_export/widgets/design_capture_wrapper.dart';
import 'package:upi_card_maker/features/preview_export/widgets/design_widgets.dart';
import 'package:upi_card_maker/features/upi_qr/upi_qr_controller.dart';
import 'package:upi_card_maker/shared/widgets/app_loading_overlay.dart';
import 'package:upi_card_maker/shared/widgets/app_text_field.dart';
import 'package:upi_card_maker/shared/widgets/color_picker_tile.dart';
import 'package:upi_card_maker/shared/widgets/common_app_bar.dart';
import 'package:upi_card_maker/shared/widgets/design_preview_frame.dart';
import 'package:upi_card_maker/shared/widgets/export_bottom_bar.dart';
import 'package:upi_card_maker/shared/widgets/premium_background.dart';
import 'package:upi_card_maker/shared/widgets/section_title.dart';

class UpiQrView extends GetView<UpiQrController> {
  const UpiQrView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppLoadingOverlay(
      child: Scaffold(
        appBar: const CommonAppBar(title: 'UPI QR Generator'),
        body: PremiumBackground(
          child: GetBuilder<UpiQrController>(
            builder: (ctrl) => Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      AppTextField(controller: ctrl.upiIdCtrl, label: 'UPI ID *', prefixIcon: Icons.account_balance_wallet, validator: Validators.upiId),
                      AppTextField(controller: ctrl.payeeNameCtrl, label: 'Payee Name *', prefixIcon: Icons.store),
                      Obx(() => SegmentedButton<bool>(
                            segments: const [
                              ButtonSegment(value: false, label: Text(AppStrings.staticQr), icon: Icon(Icons.qr_code)),
                              ButtonSegment(value: true, label: Text(AppStrings.amountQr), icon: Icon(Icons.currency_rupee)),
                            ],
                            selected: {ctrl.useAmount.value},
                            onSelectionChanged: (s) {
                              ctrl.useAmount.value = s.first;
                              ctrl.update();
                            },
                          )),
                      const SizedBox(height: 12),
                      Obx(() => ctrl.useAmount.value
                          ? AppTextField(controller: ctrl.amountCtrl, label: 'Amount', prefixIcon: Icons.currency_rupee, keyboardType: TextInputType.number)
                          : const SizedBox.shrink()),
                      AppTextField(controller: ctrl.noteCtrl, label: 'Note (optional)', prefixIcon: Icons.note_alt_outlined),
                      const SectionTitle(title: 'QR Style'),
                      Obx(() => ColorPickerTile(label: 'QR Color', selectedColor: ctrl.qrColor.value, onColorSelected: ctrl.pickQrColor)),
                      Obx(() => SwitchListTile(
                            title: const Text('Show logo in QR center'),
                            value: ctrl.showLogoInCenter.value,
                            onChanged: (v) => ctrl.showLogoInCenter.value = v,
                          )),
                      const SizedBox(height: 8),
                      DesignPreviewFrame(
                        child: DesignCaptureWrapper(
                          child: UpiQrPosterWidget(
                            payeeName: ctrl.payeeNameCtrl.text.isEmpty ? 'Payee Name' : ctrl.payeeNameCtrl.text,
                            upiId: ctrl.upiIdCtrl.text.isEmpty ? 'upi@bank' : ctrl.upiIdCtrl.text,
                            upiUri: ctrl.upiUri,
                            amount: ctrl.useAmount.value && ctrl.amountCtrl.text.isNotEmpty ? ctrl.amountCtrl.text : null,
                            note: ctrl.noteCtrl.text.isEmpty ? null : ctrl.noteCtrl.text,
                            showWatermark: shouldShowWatermark,
                            qrColor: ctrl.qrColor.value,
                            backgroundColor: ctrl.backgroundColor.value,
                            logoPath: ctrl.logoPath,
                            showLogoInCenter: ctrl.showLogoInCenter.value,
                          ),
                        ),
                      ).animate().fadeIn(duration: 400.ms),
                      const SizedBox(height: 16),
                      const Center(child: BannerAdWidget()),
                    ],
                  ),
                ),
                ExportBottomBar(
                  onSave: ctrl.saveDesign,
                  onShare: ctrl.shareDesign,
                  onExportPng: ctrl.exportPng,
                  onExportPdf: ctrl.exportPdf,
                  onPrint: ctrl.printDesign,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

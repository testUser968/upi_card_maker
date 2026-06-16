import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/services/export_service.dart';
import 'package:upi_card_maker/core/services/qr_service.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';
import 'package:upi_card_maker/core/utils/app_snackbar.dart';
import 'package:upi_card_maker/data/models/design_settings_model.dart';
import 'package:upi_card_maker/data/repositories/business_repository.dart';
import 'package:uuid/uuid.dart';

class PaymentPosterController extends GetxController {
  final BusinessRepository businessRepo = Get.find<BusinessRepository>();
  final _export = Get.find<ExportService>();
  final _storage = Get.find<StorageService>();
  final _uuid = const Uuid();

  late DesignSettingsModel settings;

  @override
  void onInit() {
    super.onInit();
    _loadSettings();
  }

  void _loadSettings() {
    final saved = _storage.getLastSettings(AppConstants.designTypePaymentPoster);
    if (saved != null) {
      settings = DesignSettingsModel.fromJson(saved);
    } else {
      settings = DesignSettingsModel(
        id: _uuid.v4(),
        designType: AppConstants.designTypePaymentPoster,
        primaryColor: AppColors.primary.toARGB32(),
        secondaryColor: AppColors.secondary.toARGB32(),
        layoutStyle: AppConstants.posterStyleFoodShop,
        posterSize: AppConstants.posterSizePortrait,
        qrSize: 160,
      );
    }
  }

  void resetSettings() {
    _storage.saveLastSettings(AppConstants.designTypePaymentPoster, {});
    _loadSettings();
    update();
    AppSnackbar.info('Customization reset');
  }

  String get upiUri {
    final profile = businessRepo.profile.value;
    if (profile == null) return '';
    return QrService.buildUpiUri(upiId: profile.upiId, payeeName: profile.businessName);
  }

  void updateSettings(DesignSettingsModel newSettings) {
    settings = newSettings;
    _storage.saveLastSettings(AppConstants.designTypePaymentPoster, settings.toJson());
    _storage.addRecentColor(newSettings.primaryColor);
    update();
  }

  Future<void> saveDesign() async => _exportDesign(saveOnly: true);
  Future<void> shareDesign() async {
    await _export.runExport(() async {
      final path = await _export.exportPng(fileName: 'poster_share_${DateTime.now().millisecondsSinceEpoch}');
      if (path != null) await _export.shareFile(path);
      return path;
    });
  }

  Future<void> exportPng() async => _exportDesign(format: 'png');
  Future<void> exportPdf() async => _exportDesign(format: 'pdf');

  Future<void> _exportDesign({String? format, bool saveOnly = false}) async {
    final profile = businessRepo.profile.value;
    if (profile == null) {
      AppSnackbar.error('Please set up business profile first');
      return;
    }
    await _export.runExport(() async {
      final fileName = 'payment_poster_${DateTime.now().millisecondsSinceEpoch}';
      String? imagePath;
      String? pdfPath;

      if (format == 'pdf') {
        pdfPath = await _export.exportPdf(fileName: fileName);
      } else {
        imagePath = await _export.exportPng(fileName: fileName);
      }

      if (imagePath != null || pdfPath != null) {
        await _export.saveDesignRecord(
          designType: AppConstants.designTypePaymentPoster,
          title: 'Poster - ${profile.businessName}',
          imagePath: imagePath,
          pdfPath: pdfPath,
          settingsJson: settings.toJson(),
        );
        if (!saveOnly) {
          await _export.showExportSuccessDialog(title: profile.businessName, imagePath: imagePath, pdfPath: pdfPath);
        } else {
          AppSnackbar.success(AppStrings.saveSuccess);
        }
        await _export.showInterstitialIfNeeded();
      }
      return null;
    });
  }

  void showCustomizeSheet() {
    Get.bottomSheet(
      _CustomizeSheet(controller: this),
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    );
  }
}

class _CustomizeSheet extends StatelessWidget {
  final PaymentPosterController controller;

  const _CustomizeSheet({required this.controller});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.65,
      maxChildSize: 0.9,
      builder: (_, scrollController) => GetBuilder<PaymentPosterController>(
        builder: (ctrl) => ListView(
          controller: scrollController,
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(AppStrings.customize, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(onPressed: ctrl.resetSettings, child: const Text(AppStrings.resetCustomization)),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(spacing: 8, children: [
              _chip('Food/Shop', AppConstants.posterStyleFoodShop, ctrl),
              _chip('Minimal', AppConstants.posterStyleMinimal, ctrl),
              _chip('Modern', AppConstants.posterStyleModern, ctrl),
            ]),
            _toggle('Show Logo', ctrl.settings.showLogo, (v) => ctrl.updateSettings(ctrl.settings.copyWith(showLogo: v))),
            _toggle('Show Owner', ctrl.settings.showOwnerName, (v) => ctrl.updateSettings(ctrl.settings.copyWith(showOwnerName: v))),
            _toggle('Show Mobile', ctrl.settings.showMobile, (v) => ctrl.updateSettings(ctrl.settings.copyWith(showMobile: v))),
            _toggle('Show WhatsApp', ctrl.settings.showWhatsapp, (v) => ctrl.updateSettings(ctrl.settings.copyWith(showWhatsapp: v))),
            _toggle('Show Address', ctrl.settings.showAddress, (v) => ctrl.updateSettings(ctrl.settings.copyWith(showAddress: v))),
            _toggle('Show Footer', ctrl.settings.showFooter, (v) => ctrl.updateSettings(ctrl.settings.copyWith(showFooter: v))),
            Slider(value: ctrl.settings.qrSize, min: 100, max: 220, divisions: 6, label: 'QR Size', onChanged: (v) => ctrl.updateSettings(ctrl.settings.copyWith(qrSize: v))),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, String style, PaymentPosterController ctrl) {
    return ChoiceChip(
      label: Text(label),
      selected: ctrl.settings.layoutStyle == style,
      onSelected: (_) => ctrl.updateSettings(ctrl.settings.copyWith(layoutStyle: style)),
    );
  }

  Widget _toggle(String label, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(title: Text(label), value: value, onChanged: onChanged, contentPadding: EdgeInsets.zero);
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/services/export_service.dart';
import 'package:upi_card_maker/core/services/qr_service.dart';
import 'package:upi_card_maker/core/utils/app_snackbar.dart';
import 'package:upi_card_maker/data/repositories/business_repository.dart';

class WhatsappQrController extends GetxController {
  final businessRepo = Get.find<BusinessRepository>();
  final _export = Get.find<ExportService>();
  final phoneCtrl = TextEditingController();

  String get whatsappUri => QrService.buildWhatsAppUri(phoneCtrl.text);

  @override
  void onInit() {
    super.onInit();
    final profile = businessRepo.profile.value;
    if (profile != null) {
      phoneCtrl.text = profile.whatsappNumber.isNotEmpty
          ? profile.whatsappNumber
          : profile.mobileNumber;
    }
    phoneCtrl.addListener(() => update());
  }

  Future<void> saveDesign() async => _exportDesign(saveOnly: true);
  Future<void> shareDesign() async {
    final path = await _export.exportPng(fileName: 'wa_share_${DateTime.now().millisecondsSinceEpoch}');
    if (path != null) await _export.shareFile(path);
  }

  Future<void> exportPng() async => _exportDesign(format: 'png');
  Future<void> exportPdf() async => _exportDesign(format: 'pdf');

  Future<void> _exportDesign({String? format, bool saveOnly = false}) async {
    if (phoneCtrl.text.trim().isEmpty) {
      AppSnackbar.error('Please enter WhatsApp number');
      return;
    }
    await _export.runExport(() async {
      final profile = businessRepo.profile.value;
      final fileName = 'whatsapp_qr_${DateTime.now().millisecondsSinceEpoch}';
      String? imagePath;
      String? pdfPath;

      if (format == 'pdf') {
        pdfPath = await _export.exportPdf(fileName: fileName);
      } else {
        imagePath = await _export.exportPng(fileName: fileName);
      }

      if (imagePath != null || pdfPath != null) {
        await _export.saveDesignRecord(
          designType: AppConstants.designTypeWhatsappQr,
          title: 'WhatsApp - ${profile?.businessName ?? phoneCtrl.text}',
          imagePath: imagePath,
          pdfPath: pdfPath,
        );
        if (!saveOnly) {
          await _export.showExportSuccessDialog(title: profile?.businessName ?? phoneCtrl.text, imagePath: imagePath, pdfPath: pdfPath);
        } else {
          AppSnackbar.success(AppStrings.saveSuccess);
        }
        await _export.showInterstitialIfNeeded();
      }
      return null;
    });
  }

  @override
  void onClose() {
    phoneCtrl.dispose();
    super.onClose();
  }
}

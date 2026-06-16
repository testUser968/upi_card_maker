import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/services/export_service.dart';
import 'package:upi_card_maker/core/services/qr_service.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';
import 'package:upi_card_maker/core/utils/app_snackbar.dart';
import 'package:upi_card_maker/core/utils/validators.dart';
import 'package:upi_card_maker/data/repositories/business_repository.dart';

class UpiQrController extends GetxController {
  final upiIdCtrl = TextEditingController();
  final payeeNameCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  final noteCtrl = TextEditingController();

  final useAmount = false.obs;
  final qrColor = const Color(0xFF3730A3).obs;
  final backgroundColor = Colors.white.obs;
  final showLogoInCenter = false.obs;

  final _export = Get.find<ExportService>();
  final _businessRepo = Get.find<BusinessRepository>();
  final _storage = Get.find<StorageService>();

  String? get logoPath => _businessRepo.profile.value?.logoPath;

  String get upiUri => QrService.buildUpiUri(
        upiId: upiIdCtrl.text,
        payeeName: payeeNameCtrl.text,
        amount: useAmount.value && amountCtrl.text.isNotEmpty ? amountCtrl.text : null,
        note: noteCtrl.text.isEmpty ? null : noteCtrl.text,
      );

  @override
  void onInit() {
    super.onInit();
    final profile = _businessRepo.profile.value;
    if (profile != null) {
      upiIdCtrl.text = profile.upiId;
      payeeNameCtrl.text = profile.businessName;
    }
    for (final c in [upiIdCtrl, payeeNameCtrl, amountCtrl, noteCtrl]) {
      c.addListener(_update);
    }
  }

  void _update() => update();

  void pickQrColor(Color c) {
    qrColor.value = c;
    _storage.addRecentColor(c.toARGB32());
    update();
  }

  Future<void> saveDesign() async => _exportDesign(saveOnly: true);
  Future<void> shareDesign() async {
    await _export.runExport(() async {
      final path = await _export.exportPng(fileName: 'upi_qr_share_${DateTime.now().millisecondsSinceEpoch}');
      if (path != null) await _export.shareFile(path);
      return path;
    });
  }

  Future<void> exportPng() async => _exportDesign(format: 'png');
  Future<void> exportPdf() async => _exportDesign(format: 'pdf');

  Future<void> printDesign() async {
    await _export.runExport(() async {
      await _export.printPdf(fileName: 'upi_qr_print_${DateTime.now().millisecondsSinceEpoch}');
      return null;
    });
  }

  Future<void> _exportDesign({String? format, bool saveOnly = false}) async {
    if (Validators.upiId(upiIdCtrl.text) != null) {
      AppSnackbar.error(AppStrings.invalidUpiId);
      return;
    }
    await _export.runExport(() async {
      final fileName = 'upi_qr_${DateTime.now().millisecondsSinceEpoch}';
      String? imagePath;
      String? pdfPath;

      if (format == 'pdf') {
        pdfPath = await _export.exportPdf(fileName: fileName);
      } else if (format != null || saveOnly) {
        imagePath = await _export.exportPng(fileName: fileName);
      }

      if (imagePath != null || pdfPath != null) {
        await _export.saveDesignRecord(
          designType: AppConstants.designTypeUpiQr,
          title: 'UPI QR - ${payeeNameCtrl.text}',
          imagePath: imagePath,
          pdfPath: pdfPath,
        );
        if (!saveOnly) {
          await _export.showExportSuccessDialog(title: payeeNameCtrl.text, imagePath: imagePath, pdfPath: pdfPath);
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
    upiIdCtrl.dispose();
    payeeNameCtrl.dispose();
    amountCtrl.dispose();
    noteCtrl.dispose();
    super.onClose();
  }
}

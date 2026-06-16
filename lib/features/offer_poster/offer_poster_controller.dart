import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/services/export_service.dart';
import 'package:upi_card_maker/core/services/qr_service.dart';
import 'package:upi_card_maker/core/utils/app_snackbar.dart';
import 'package:upi_card_maker/data/repositories/business_repository.dart';

class OfferPosterController extends GetxController {
  final businessRepo = Get.find<BusinessRepository>();
  final _export = Get.find<ExportService>();

  final titleCtrl = TextEditingController(text: 'Special Offer');
  final subtitleCtrl = TextEditingController(text: 'Buy 2 Get 1 Free');
  final discountCtrl = TextEditingController();
  final validityCtrl = TextEditingController();
  final ctaCtrl = TextEditingController(text: 'Order Now');

  final includeUpiQr = true.obs;
  final includeWhatsappQr = false.obs;
  final primaryColor = AppColors.primary.obs;
  final layoutStyle = AppConstants.offerStyleFestival.obs;

  String? get upiUri {
    final profile = businessRepo.profile.value;
    if (profile == null || !includeUpiQr.value) return null;
    return QrService.buildUpiUri(upiId: profile.upiId, payeeName: profile.businessName);
  }

  String? get whatsappUri {
    final profile = businessRepo.profile.value;
    if (profile == null || !includeWhatsappQr.value) return null;
    final phone = profile.whatsappNumber.isNotEmpty ? profile.whatsappNumber : profile.mobileNumber;
    if (phone.isEmpty) return null;
    return QrService.buildWhatsAppUri(phone);
  }

  void updatePreview() => update();

  @override
  void onInit() {
    super.onInit();
    for (final ctrl in [titleCtrl, subtitleCtrl, discountCtrl, validityCtrl, ctaCtrl]) {
      ctrl.addListener(updatePreview);
    }
  }

  Future<void> saveDesign() async => _exportDesign(saveOnly: true);
  Future<void> shareDesign() async {
    final path = await _export.exportPng(fileName: 'offer_share_${DateTime.now().millisecondsSinceEpoch}');
    if (path != null) await _export.shareFile(path);
  }

  Future<void> exportPng() async => _exportDesign(format: 'png');
  Future<void> exportPdf() async => _exportDesign(format: 'pdf');

  Future<void> _exportDesign({String? format, bool saveOnly = false}) async {
    await _export.runExport(() async {
      final fileName = 'offer_poster_${DateTime.now().millisecondsSinceEpoch}';
      String? imagePath;
      String? pdfPath;

      if (format == 'pdf') {
        pdfPath = await _export.exportPdf(fileName: fileName);
      } else {
        imagePath = await _export.exportPng(fileName: fileName);
      }

      if (imagePath != null || pdfPath != null) {
        await _export.saveDesignRecord(
          designType: AppConstants.designTypeOfferPoster,
          title: titleCtrl.text,
          imagePath: imagePath,
          pdfPath: pdfPath,
        );
        if (!saveOnly) {
          await _export.showExportSuccessDialog(title: titleCtrl.text, imagePath: imagePath, pdfPath: pdfPath);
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
    titleCtrl.dispose();
    subtitleCtrl.dispose();
    discountCtrl.dispose();
    validityCtrl.dispose();
    ctaCtrl.dispose();
    super.onClose();
  }
}

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:upi_card_maker/ads/interstitial_ad_service.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';
import 'package:upi_card_maker/data/models/design_model.dart';
import 'package:upi_card_maker/data/repositories/design_repository.dart';
import 'package:uuid/uuid.dart';

class ExportService extends GetxService {
  final ScreenshotController screenshotController = ScreenshotController();
  final isExporting = false.obs;
  final _uuid = const Uuid();

  Future<String> _getExportsDir() async {
    final dir = await getApplicationDocumentsDirectory();
    final exportsDir = Directory('${dir.path}/exports');
    if (!await exportsDir.exists()) {
      await exportsDir.create(recursive: true);
    }
    return exportsDir.path;
  }

  Future<Uint8List?> captureWidget() async {
    return screenshotController.capture(pixelRatio: 3.0);
  }

  Future<String?> exportPng({
    required String fileName,
    Uint8List? imageBytes,
  }) async {
    final bytes = imageBytes ?? await captureWidget();
    if (bytes == null) return null;

    final path = '${await _getExportsDir()}/$fileName.png';
    await File(path).writeAsBytes(bytes);
    return path;
  }

  Future<String?> exportPdf({
    required String fileName,
    Uint8List? imageBytes,
    PdfPageFormat format = PdfPageFormat.a4,
  }) async {
    final bytes = imageBytes ?? await captureWidget();
    if (bytes == null) return null;

    final pdf = pw.Document();
    final image = pw.MemoryImage(bytes);

    pdf.addPage(
      pw.Page(
        pageFormat: format,
        build: (context) => pw.Center(child: pw.Image(image, fit: pw.BoxFit.contain)),
      ),
    );

    final pdfBytes = await pdf.save();
    final path = '${await _getExportsDir()}/$fileName.pdf';
    await File(path).writeAsBytes(pdfBytes);
    return path;
  }

  Future<void> shareFile(String path, {String? text}) async {
    await Share.shareXFiles([XFile(path)], text: text);
  }

  Future<void> printPdf({String? pdfPath, Uint8List? imageBytes, String? fileName}) async {
    String? path = pdfPath;
    if (path == null) {
      path = await exportPdf(fileName: fileName ?? 'print_${DateTime.now().millisecondsSinceEpoch}');
    }
    if (path == null || !File(path).existsSync()) return;
    await Printing.layoutPdf(onLayout: (_) async => File(path!).readAsBytes());
  }

  Future<DesignModel?> saveDesignRecord({
    required String designType,
    required String title,
    String? imagePath,
    String? pdfPath,
    Map<String, dynamic>? settingsJson,
  }) async {
    final design = DesignModel(
      id: _uuid.v4(),
      designType: designType,
      title: title,
      imagePath: imagePath,
      pdfPath: pdfPath,
      createdAt: DateTime.now(),
      settingsJson: settingsJson,
    );
    await Get.find<DesignRepository>().saveDesign(design);
    return design;
  }

  Future<void> showInterstitialIfNeeded() async {
    if (!Get.find<StorageService>().isPremiumUser) {
      await Get.find<InterstitialAdService>().showAd();
    }
  }

  Future<T?> runExport<T>(Future<T?> Function() action) async {
    isExporting.value = true;
    try {
      return await action();
    } finally {
      isExporting.value = false;
    }
  }

  Future<void> showExportSuccessDialog({
    required String title,
    String? imagePath,
    String? pdfPath,
  }) async {
    final path = imagePath ?? pdfPath;
    await Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusLg)),
        title: Row(
          children: [
            Icon(Icons.check_circle, color: AppColors.success),
            const SizedBox(width: 8),
            Expanded(child: Text(AppStrings.exportSuccess)),
          ],
        ),
        content: Text(title),
        actions: [
          if (path != null)
            TextButton(
              onPressed: () {
                Get.back();
                shareFile(path, text: title);
              },
              child: const Text(AppStrings.share),
            ),
          TextButton(onPressed: () => Get.back(), child: const Text(AppStrings.done)),
        ],
      ),
    );
  }

  Widget watermarkOverlay({required Widget child, required bool showWatermark}) {
    if (!showWatermark) return child;
    return Stack(
      children: [
        child,
        Positioned(
          bottom: 8,
          right: 8,
          child: Text(
            AppConstants.watermarkText,
            style: const TextStyle(fontSize: 10, color: Color(0x99000000), fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}

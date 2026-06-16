import 'dart:io';

import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/services/export_service.dart';
import 'package:upi_card_maker/core/utils/app_snackbar.dart';
import 'package:upi_card_maker/data/models/design_model.dart';
import 'package:upi_card_maker/data/repositories/design_repository.dart';
import 'package:upi_card_maker/shared/dialogs/delete_confirm_dialog.dart';

class DesignPreviewController extends GetxController {
  final designRepo = Get.find<DesignRepository>();
  final _export = Get.find<ExportService>();
  late DesignModel design;

  @override
  void onInit() {
    super.onInit();
    design = Get.arguments as DesignModel;
  }

  String? get previewPath => design.imagePath ?? design.pdfPath;

  Future<void> share() async {
    final path = previewPath;
    if (path == null || !File(path).existsSync()) {
      AppSnackbar.error('File not found');
      return;
    }
    await Share.shareXFiles([XFile(path)], text: design.title);
  }

  Future<void> exportAgain() async {
    final path = previewPath;
    if (path == null || !File(path).existsSync()) {
      AppSnackbar.error('File not found');
      return;
    }
    await _export.shareFile(path, text: design.title);
    await _export.showInterstitialIfNeeded();
  }

  Future<void> printDesign() async {
    if (design.pdfPath != null && File(design.pdfPath!).existsSync()) {
      await _export.printPdf(pdfPath: design.pdfPath);
    } else if (design.imagePath != null) {
      await _export.printPdf(fileName: 'print_${design.id}');
    }
  }

  Future<void> deleteDesign() async {
    final confirmed = await DeleteConfirmDialog.show(itemName: design.title);
    if (!confirmed) return;
    await designRepo.deleteDesign(design.id);
    AppSnackbar.success(AppStrings.deleteSuccess);
    Get.back();
  }
}

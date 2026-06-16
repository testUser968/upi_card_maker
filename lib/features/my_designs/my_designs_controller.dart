import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:upi_card_maker/app/routes/app_routes.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/services/export_service.dart';
import 'package:upi_card_maker/core/utils/app_snackbar.dart';
import 'package:upi_card_maker/data/models/design_model.dart';
import 'package:upi_card_maker/data/repositories/design_repository.dart';
import 'package:upi_card_maker/shared/dialogs/delete_confirm_dialog.dart';

class MyDesignsController extends GetxController with GetSingleTickerProviderStateMixin {
  final designRepo = Get.find<DesignRepository>();
  final _export = Get.find<ExportService>();
  late TabController tabController;

  final tabs = [
    AppConstants.designTypeAll,
    AppConstants.designTypeUpiQr,
    AppConstants.designTypePaymentPoster,
    AppConstants.designTypeBusinessCard,
    AppConstants.designTypeWhatsappQr,
    AppConstants.designTypeOfferPoster,
  ];

  final tabLabels = ['All', 'UPI QR', 'Posters', 'Cards', 'WhatsApp', 'Offers'];

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
  }

  @override
  void onReady() {
    super.onReady();
    designRepo.loadDesigns();
  }

  Future<void> shareDesign(DesignModel design) async {
    final path = design.imagePath ?? design.pdfPath;
    if (path == null || !File(path).existsSync()) {
      AppSnackbar.error('File not found');
      return;
    }
    await Share.shareXFiles([XFile(path)], text: design.title);
  }

  Future<void> duplicateDesign(DesignModel design) async {
    await designRepo.duplicateDesign(design);
    AppSnackbar.success('Design duplicated');
  }

  Future<void> renameDesign(DesignModel design) async {
    final ctrl = TextEditingController(text: design.title);
    final newTitle = await Get.dialog<String>(
      AlertDialog(
        title: const Text(AppStrings.renameDesign),
        content: TextField(controller: ctrl, decoration: const InputDecoration(hintText: AppStrings.enterNewTitle)),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text(AppStrings.cancel)),
          TextButton(onPressed: () => Get.back(result: ctrl.text), child: const Text(AppStrings.confirm)),
        ],
      ),
    );
    if (newTitle != null && newTitle.trim().isNotEmpty) {
      await designRepo.renameDesign(design.id, newTitle.trim());
      AppSnackbar.success('Renamed successfully');
    }
  }

  Future<void> deleteDesign(DesignModel design) async {
    final confirmed = await DeleteConfirmDialog.show(itemName: design.title);
    if (!confirmed) return;
    await designRepo.deleteDesign(design.id);
    AppSnackbar.success(AppStrings.deleteSuccess);
  }

  Future<void> exportAgain(DesignModel design) async {
    final path = design.imagePath ?? design.pdfPath;
    if (path == null || !File(path).existsSync()) {
      AppSnackbar.error('File not found');
      return;
    }
    await _export.shareFile(path, text: design.title);
    await _export.showInterstitialIfNeeded();
  }

  void goCreate() => Get.offNamed(AppRoutes.home);

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}

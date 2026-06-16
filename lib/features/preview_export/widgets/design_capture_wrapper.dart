import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';
import 'package:upi_card_maker/core/services/export_service.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';

class DesignCaptureWrapper extends StatelessWidget {
  final Widget child;

  const DesignCaptureWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final exportService = Get.find<ExportService>();

    return Screenshot(
      controller: exportService.screenshotController,
      child: child,
    );
  }
}

bool get shouldShowWatermark => !Get.find<StorageService>().isPremiumUser;

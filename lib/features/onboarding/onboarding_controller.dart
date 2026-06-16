import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/app/routes/app_routes.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;
  final StorageService _storage = Get.find<StorageService>();

  final slides = [
    {
      'icon': Icons.qr_code_2,
      'title': AppStrings.onboardingTitle1,
      'desc': AppStrings.onboardingDesc1,
    },
    {
      'icon': Icons.business_center,
      'title': AppStrings.onboardingTitle2,
      'desc': AppStrings.onboardingDesc2,
    },
    {
      'icon': Icons.share,
      'title': AppStrings.onboardingTitle3,
      'desc': AppStrings.onboardingDesc3,
    },
  ];

  void onPageChanged(int index) => currentPage.value = index;

  Future<void> getStarted() async {
    await _storage.setOnboardingDone(true);
    Get.offAllNamed(AppRoutes.businessProfile);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}

import 'package:get/get.dart';
import 'package:upi_card_maker/app/routes/app_routes.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';

class SplashController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!_storage.onboardingDone.value) {
      Get.offAllNamed(AppRoutes.onboarding);
    } else if (!_storage.hasBusinessProfile()) {
      Get.offAllNamed(AppRoutes.businessProfile);
    } else {
      Get.offAllNamed(AppRoutes.home);
    }
  }
}

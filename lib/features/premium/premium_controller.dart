import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';
import 'package:upi_card_maker/core/utils/app_snackbar.dart';

class PremiumController extends GetxController {
  final _storage = Get.find<StorageService>();
  final isActivating = false.obs;

  Future<void> activatePremiumDemo() async {
    isActivating.value = true;
    await Future.delayed(const Duration(milliseconds: 500));
    await _storage.setPremium(true);
    isActivating.value = false;
    AppSnackbar.success(AppStrings.premiumActivated);
    Get.back();
  }
}

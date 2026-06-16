import 'package:get/get.dart';
import 'package:upi_card_maker/ads/interstitial_ad_service.dart';
import 'package:upi_card_maker/core/services/ad_service.dart';
import 'package:upi_card_maker/core/services/export_service.dart';
import 'package:upi_card_maker/data/repositories/business_repository.dart';
import 'package:upi_card_maker/data/repositories/design_repository.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(BusinessRepository(), permanent: true);
    Get.put(DesignRepository(), permanent: true);
    Get.put(ExportService(), permanent: true);
    Get.put(AdService(), permanent: true);
    Get.put(InterstitialAdService(), permanent: true);
  }
}

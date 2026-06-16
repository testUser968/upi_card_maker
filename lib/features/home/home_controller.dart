import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/app/routes/app_routes.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/data/models/design_model.dart';
import 'package:upi_card_maker/data/repositories/business_repository.dart';
import 'package:upi_card_maker/data/repositories/design_repository.dart';

class HomeController extends GetxController {
  final BusinessRepository businessRepo = Get.find<BusinessRepository>();
  final DesignRepository designRepo = Get.find<DesignRepository>();

  List<DesignModel> get recentDesigns => designRepo.getRecent(limit: 5);

  void goToSettings() => Get.toNamed(AppRoutes.settings);
  void goToProfile() => Get.toNamed(AppRoutes.businessProfile);
  void goToUpiQr() => Get.toNamed(AppRoutes.upiQr);
  void goToPaymentPoster() => Get.toNamed(AppRoutes.paymentPoster);
  void goToBusinessCard() => Get.toNamed(AppRoutes.businessCard);
  void goToWhatsappQr() => Get.toNamed(AppRoutes.whatsappQr);
  void goToOfferPoster() => Get.toNamed(AppRoutes.offerPoster);
  void goToMyDesigns() => Get.toNamed(AppRoutes.myDesigns);

  void showCreateMenu() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppStrings.createNew, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(leading: const Icon(Icons.qr_code_2), title: const Text(AppStrings.createUpiQr), onTap: () { Get.back(); goToUpiQr(); }),
            ListTile(leading: const Icon(Icons.payment), title: const Text(AppStrings.paymentPoster), onTap: () { Get.back(); goToPaymentPoster(); }),
            ListTile(leading: const Icon(Icons.business_center), title: const Text(AppStrings.businessCard), onTap: () { Get.back(); goToBusinessCard(); }),
            ListTile(leading: const Icon(Icons.local_offer), title: const Text(AppStrings.offerPoster), onTap: () { Get.back(); goToOfferPoster(); }),
          ],
        ),
      ),
    );
  }

  @override
  void onReady() {
    super.onReady();
    designRepo.loadDesigns();
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/app/routes/app_routes.dart';
import 'package:upi_card_maker/features/business_card/business_card_controller.dart';
import 'package:upi_card_maker/features/business_card/business_card_view.dart';
import 'package:upi_card_maker/features/business_profile/business_profile_controller.dart';
import 'package:upi_card_maker/features/business_profile/business_profile_view.dart';
import 'package:upi_card_maker/features/home/home_controller.dart';
import 'package:upi_card_maker/features/home/home_view.dart';
import 'package:upi_card_maker/features/my_designs/my_designs_controller.dart';
import 'package:upi_card_maker/features/my_designs/my_designs_view.dart';
import 'package:upi_card_maker/features/offer_poster/offer_poster_controller.dart';
import 'package:upi_card_maker/features/offer_poster/offer_poster_view.dart';
import 'package:upi_card_maker/features/onboarding/onboarding_view.dart';
import 'package:upi_card_maker/features/payment_poster/payment_poster_controller.dart';
import 'package:upi_card_maker/features/payment_poster/payment_poster_view.dart';
import 'package:upi_card_maker/features/premium/premium_controller.dart';
import 'package:upi_card_maker/features/premium/premium_view.dart';
import 'package:upi_card_maker/features/preview_export/design_preview_controller.dart';
import 'package:upi_card_maker/features/preview_export/design_preview_view.dart';
import 'package:upi_card_maker/features/settings/settings_controller.dart';
import 'package:upi_card_maker/features/settings/settings_view.dart';
import 'package:upi_card_maker/features/splash/splash_view.dart';
import 'package:upi_card_maker/features/upi_qr/upi_qr_controller.dart';
import 'package:upi_card_maker/features/upi_qr/upi_qr_view.dart';
import 'package:upi_card_maker/features/whatsapp_qr/whatsapp_qr_controller.dart';
import 'package:upi_card_maker/features/whatsapp_qr/whatsapp_qr_view.dart';

class AppPages {
  AppPages._();

  static const initial = AppRoutes.splash;

  static GetPage _page<T extends GetxController>({
    required String name,
    required Widget page,
    required T Function() create,
  }) {
    return GetPage(
      name: name,
      page: () => page,
      binding: BindingsBuilder(() => Get.lazyPut<T>(create, fenix: true)),
    );
  }

  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => const SplashView()),
    GetPage(name: AppRoutes.onboarding, page: () => const OnboardingView()),
    _page(name: AppRoutes.businessProfile, page: const BusinessProfileView(), create: BusinessProfileController.new),
    _page(name: AppRoutes.home, page: const HomeView(), create: HomeController.new),
    _page(name: AppRoutes.upiQr, page: const UpiQrView(), create: UpiQrController.new),
    _page(name: AppRoutes.paymentPoster, page: const PaymentPosterView(), create: PaymentPosterController.new),
    _page(name: AppRoutes.businessCard, page: const BusinessCardView(), create: BusinessCardController.new),
    _page(name: AppRoutes.whatsappQr, page: const WhatsappQrView(), create: WhatsappQrController.new),
    _page(name: AppRoutes.offerPoster, page: const OfferPosterView(), create: OfferPosterController.new),
    _page(name: AppRoutes.myDesigns, page: const MyDesignsView(), create: MyDesignsController.new),
    _page(name: AppRoutes.settings, page: const SettingsView(), create: SettingsController.new),
    _page(name: AppRoutes.premium, page: const PremiumView(), create: PremiumController.new),
    _page(name: AppRoutes.designPreview, page: const DesignPreviewView(), create: DesignPreviewController.new),
  ];
}

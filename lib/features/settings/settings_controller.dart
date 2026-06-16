import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:upi_card_maker/app/routes/app_routes.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/core/constants/app_links.dart';
import 'package:upi_card_maker/core/utils/app_launcher.dart';

class SettingsController extends GetxController {
  void editProfile() => Get.toNamed(AppRoutes.businessProfile);
  void openPrivacy() => AppLauncher.openUrl(AppLinks.privacyPolicy);
  void openTerms() => AppLauncher.openUrl(AppLinks.termsAndConditions);
  void rateUs() => AppLauncher.openUrl(AppLinks.playStoreUrl);
  void shareApp() => Share.share(AppLinks.shareAppMessage);
  void feedback() => AppLauncher.openEmail(AppLinks.feedbackEmail);
  void goPremium() => Get.toNamed(AppRoutes.premium);

  String get appVersion => AppConstants.appVersion;
}

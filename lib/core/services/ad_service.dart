import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:upi_card_maker/ads/ad_ids.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';

class AdService extends GetxService {
  Future<AdService> init() async {
    await MobileAds.instance.initialize();
    return this;
  }

  bool get shouldShowAds => !Get.find<StorageService>().isPremiumUser;

  BannerAd createBannerAd({required void Function(Ad) onAdLoaded}) {
    return BannerAd(
      adUnitId: AdIds.bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: onAdLoaded,
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
        },
      ),
    )..load();
  }
}

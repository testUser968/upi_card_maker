import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:upi_card_maker/ads/ad_ids.dart';
import 'package:upi_card_maker/core/services/ad_service.dart';

class InterstitialAdService extends GetxService {
  InterstitialAd? _interstitialAd;
  bool _isLoading = false;

  Future<void> loadAd() async {
    if (!Get.find<AdService>().shouldShowAds || _isLoading) return;
    _isLoading = true;

    await InterstitialAd.load(
      adUnitId: AdIds.interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isLoading = false;
        },
        onAdFailedToLoad: (error) {
          _interstitialAd = null;
          _isLoading = false;
        },
      ),
    );
  }

  Future<void> showAd() async {
    if (!Get.find<AdService>().shouldShowAds) return;

    if (_interstitialAd == null) {
      await loadAd();
    }

    final ad = _interstitialAd;
    if (ad == null) return;

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitialAd = null;
        loadAd();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _interstitialAd = null;
        loadAd();
      },
    );

    await ad.show();
    _interstitialAd = null;
  }

  @override
  void onInit() {
    super.onInit();
    loadAd();
  }
}

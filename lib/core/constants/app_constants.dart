class AppConstants {
  AppConstants._();

  static const String appName = 'PayCard Maker';
  static const String appTagline = 'UPI QR & Business Card';
  static const String watermarkText = 'Made with PayCard Maker';
  static const String appVersion = '1.0.0';

  static const String hiveBoxSettings = 'settings_box';
  static const String hiveBoxProfile = 'profile_box';
  static const String hiveBoxDesigns = 'designs_box';

  static const String keyOnboardingDone = 'onboarding_done';
  static const String keyIsPremium = 'is_premium';
  static const String keyBusinessProfile = 'business_profile';
  static const String keyRecentColors = 'recent_colors';

  static const String designTypeAll = 'all';

  static const String designTypeUpiQr = 'upi_qr';
  static const String designTypePaymentPoster = 'payment_poster';
  static const String designTypeBusinessCard = 'business_card';
  static const String designTypeWhatsappQr = 'whatsapp_qr';
  static const String designTypeOfferPoster = 'offer_poster';

  static const String posterStyleFoodShop = 'food_shop';
  static const String posterStyleMinimal = 'minimal';
  static const String posterStyleModern = 'modern_business';

  static const String cardLayoutHorizontal = 'horizontal';
  static const String cardLayoutVertical = 'vertical';

  static const String posterSizeSquare = 'square';
  static const String posterSizePortrait = 'portrait';
  static const String posterSizeA4 = 'a4';

  static const String offerStyleFestival = 'festival';
  static const String offerStyleMinimal = 'minimal_business';

  static String lastSettingsKey(String designType) => 'last_settings_$designType';

  static const List<String> businessCategories = [
    'Food Stall',
    'Grocery Shop',
    'Salon & Beauty',
    'Tuition & Coaching',
    'Freelancer',
    'Home Business',
    'Service Provider',
    'Retail Shop',
    'Other',
  ];
}

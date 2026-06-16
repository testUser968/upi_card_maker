import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/data/models/business_profile_model.dart';
import 'package:upi_card_maker/data/models/design_model.dart';

class StorageService extends GetxService {
  late Box _settingsBox;
  late Box _profileBox;
  late Box _designsBox;

  final RxBool isPremium = false.obs;
  final RxBool onboardingDone = false.obs;

  Future<StorageService> init() async {
    await Hive.initFlutter();
    _settingsBox = await Hive.openBox(AppConstants.hiveBoxSettings);
    _profileBox = await Hive.openBox(AppConstants.hiveBoxProfile);
    _designsBox = await Hive.openBox(AppConstants.hiveBoxDesigns);

    isPremium.value = _settingsBox.get(AppConstants.keyIsPremium, defaultValue: false);
    onboardingDone.value =
        _settingsBox.get(AppConstants.keyOnboardingDone, defaultValue: false);
    return this;
  }

  // Settings
  Future<void> setOnboardingDone(bool value) async {
    await _settingsBox.put(AppConstants.keyOnboardingDone, value);
    onboardingDone.value = value;
  }

  Future<void> setPremium(bool value) async {
    await _settingsBox.put(AppConstants.keyIsPremium, value);
    isPremium.value = value;
  }

  bool get isPremiumUser => isPremium.value;

  // Business Profile
  BusinessProfileModel? getBusinessProfile() {
    final data = _profileBox.get(AppConstants.keyBusinessProfile);
    if (data == null) return null;
    return BusinessProfileModel.fromJson(Map<String, dynamic>.from(data as Map));
  }

  Future<void> saveBusinessProfile(BusinessProfileModel profile) async {
    await _profileBox.put(AppConstants.keyBusinessProfile, profile.toJson());
  }

  bool hasBusinessProfile() => getBusinessProfile() != null;

  // Designs
  List<DesignModel> getAllDesigns() {
    return _designsBox.values
        .map((e) => DesignModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  List<DesignModel> getDesignsByType(String designType) {
    return getAllDesigns().where((d) => d.designType == designType).toList();
  }

  Future<void> saveDesign(DesignModel design) async {
    await _designsBox.put(design.id, design.toJson());
  }

  Future<void> deleteDesign(String id) async {
    await _designsBox.delete(id);
  }

  DesignModel? getDesign(String id) {
    final data = _designsBox.get(id);
    if (data == null) return null;
    return DesignModel.fromJson(Map<String, dynamic>.from(data as Map));
  }

  // Recent colors (max 8)
  List<int> getRecentColors() {
    final list = _settingsBox.get(AppConstants.keyRecentColors);
    if (list == null) return [];
    return List<int>.from(list as List);
  }

  Future<void> addRecentColor(int color) async {
    final colors = getRecentColors();
    colors.remove(color);
    colors.insert(0, color);
    if (colors.length > 8) colors.removeRange(8, colors.length);
    await _settingsBox.put(AppConstants.keyRecentColors, colors);
  }

  // Last design settings per type
  Map<String, dynamic>? getLastSettings(String designType) {
    final data = _settingsBox.get(AppConstants.lastSettingsKey(designType));
    if (data == null) return null;
    return Map<String, dynamic>.from(data as Map);
  }

  Future<void> saveLastSettings(String designType, Map<String, dynamic> settings) async {
    await _settingsBox.put(AppConstants.lastSettingsKey(designType), settings);
  }
}

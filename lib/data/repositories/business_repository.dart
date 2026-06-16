import 'package:get/get.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';
import 'package:upi_card_maker/data/models/business_profile_model.dart';

class BusinessRepository extends GetxService {
  final StorageService _storage = Get.find<StorageService>();
  final Rxn<BusinessProfileModel> profile = Rxn<BusinessProfileModel>();

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  void loadProfile() {
    profile.value = _storage.getBusinessProfile();
  }

  Future<void> saveProfile(BusinessProfileModel model) async {
    await _storage.saveBusinessProfile(model);
    profile.value = model;
  }

  bool get hasProfile => profile.value != null;
}

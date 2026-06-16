import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:upi_card_maker/app/routes/app_routes.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/data/models/business_profile_model.dart';
import 'package:upi_card_maker/data/repositories/business_repository.dart';
import 'package:uuid/uuid.dart';

class BusinessProfileController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final businessNameCtrl = TextEditingController();
  final ownerNameCtrl = TextEditingController();
  final upiIdCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final whatsappCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final websiteCtrl = TextEditingController();
  final instagramCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  final selectedCategory = AppConstants.businessCategories.first.obs;
  final logoPath = RxnString();
  final isSaving = false.obs;
  final isEditMode = false.obs;

  final _repo = Get.find<BusinessRepository>();
  final _picker = ImagePicker();
  final _uuid = const Uuid();

  @override
  void onInit() {
    super.onInit();
    _loadExisting();
  }

  void _loadExisting() {
    final profile = _repo.profile.value;
    if (profile == null) return;
    isEditMode.value = true;
    businessNameCtrl.text = profile.businessName;
    ownerNameCtrl.text = profile.ownerName;
    upiIdCtrl.text = profile.upiId;
    mobileCtrl.text = profile.mobileNumber;
    whatsappCtrl.text = profile.whatsappNumber;
    emailCtrl.text = profile.email;
    websiteCtrl.text = profile.website;
    instagramCtrl.text = profile.instagram;
    addressCtrl.text = profile.address;
    selectedCategory.value = profile.category;
    logoPath.value = profile.logoPath;
  }

  Future<void> pickLogo() async {
    final image = await _picker.pickImage(source: ImageSource.gallery, maxWidth: 512);
    if (image != null) logoPath.value = image.path;
  }

  Future<void> saveProfile() async {
    if (!formKey.currentState!.validate()) return;
    isSaving.value = true;

    final existing = _repo.profile.value;
    final now = DateTime.now();
    final profile = BusinessProfileModel(
      id: existing?.id ?? _uuid.v4(),
      businessName: businessNameCtrl.text.trim(),
      ownerName: ownerNameCtrl.text.trim(),
      category: selectedCategory.value,
      upiId: upiIdCtrl.text.trim(),
      mobileNumber: mobileCtrl.text.trim(),
      whatsappNumber: whatsappCtrl.text.trim().isEmpty
          ? mobileCtrl.text.trim()
          : whatsappCtrl.text.trim(),
      email: emailCtrl.text.trim(),
      website: websiteCtrl.text.trim(),
      instagram: instagramCtrl.text.trim(),
      address: addressCtrl.text.trim(),
      logoPath: logoPath.value,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    await _repo.saveProfile(profile);
    isSaving.value = false;
    await Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(children: [Icon(Icons.check_circle, color: Colors.green.shade600), const SizedBox(width: 8), const Text('Success')]),
        content: const Text(AppStrings.profileSaved),
        actions: [TextButton(onPressed: () { Get.back(); Get.offAllNamed(AppRoutes.home); }, child: const Text('Continue'))],
      ),
      barrierDismissible: false,
    );
  }

  @override
  void onClose() {
    businessNameCtrl.dispose();
    ownerNameCtrl.dispose();
    upiIdCtrl.dispose();
    mobileCtrl.dispose();
    whatsappCtrl.dispose();
    emailCtrl.dispose();
    websiteCtrl.dispose();
    instagramCtrl.dispose();
    addressCtrl.dispose();
    super.onClose();
  }
}

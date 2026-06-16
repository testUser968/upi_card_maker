import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/core/utils/validators.dart';
import 'package:upi_card_maker/features/business_profile/business_profile_controller.dart';
import 'package:upi_card_maker/shared/widgets/app_gradient_button.dart';
import 'package:upi_card_maker/shared/widgets/app_text_field.dart';
import 'package:upi_card_maker/shared/widgets/common_app_bar.dart';
import 'package:upi_card_maker/shared/widgets/premium_background.dart';
import 'package:upi_card_maker/shared/widgets/section_title.dart';

class BusinessProfileView extends GetView<BusinessProfileController> {
  const BusinessProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(title: 'Business Profile', showBack: controller.isEditMode.value),
      body: PremiumBackground(
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _section(AppStrings.sectionBranding, [
                      Obx(() => GestureDetector(
                            onTap: controller.pickLogo,
                            child: Center(
                              child: Container(
                                width: 110,
                                height: 110,
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: AppColors.primary, width: 2),
                                  boxShadow: AppColors.cardShadowList,
                                ),
                                child: controller.logoPath.value != null
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(18),
                                        child: Image.file(File(controller.logoPath.value!), fit: BoxFit.cover),
                                      )
                                    : Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.add_a_photo, color: AppColors.primary, size: 32),
                                          const SizedBox(height: 6),
                                          Text('Add Logo', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                                        ],
                                      ),
                              ),
                            ),
                          )),
                    ]),
                    _section(AppStrings.sectionBusinessInfo, [
                      AppTextField(controller: controller.businessNameCtrl, label: 'Business Name *', prefixIcon: Icons.store, validator: Validators.businessName),
                      AppTextField(controller: controller.ownerNameCtrl, label: 'Owner Name *', prefixIcon: Icons.person, validator: Validators.ownerName),
                      Obx(() => DropdownButtonFormField<String>(
                            initialValue: controller.selectedCategory.value,
                            decoration: InputDecoration(
                              labelText: 'Business Category',
                              prefixIcon: const Icon(Icons.category, color: AppColors.primary),
                              filled: true,
                              fillColor: AppColors.surface,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                            ),
                            items: AppConstants.businessCategories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                            onChanged: (v) => controller.selectedCategory.value = v!,
                          )),
                    ]),
                    _section(AppStrings.sectionPaymentInfo, [
                      AppTextField(controller: controller.upiIdCtrl, label: 'UPI ID *', hint: 'yourname@bank', prefixIcon: Icons.account_balance_wallet, validator: Validators.upiId),
                    ]),
                    _section(AppStrings.sectionContactInfo, [
                      AppTextField(controller: controller.mobileCtrl, label: 'Mobile Number *', prefixIcon: Icons.phone, keyboardType: TextInputType.phone, validator: Validators.mobile),
                      AppTextField(controller: controller.whatsappCtrl, label: 'WhatsApp Number', prefixIcon: Icons.chat, hint: 'Same as mobile if empty', keyboardType: TextInputType.phone),
                      AppTextField(controller: controller.emailCtrl, label: 'Email', prefixIcon: Icons.email, keyboardType: TextInputType.emailAddress, validator: Validators.emailOptional),
                      AppTextField(controller: controller.websiteCtrl, label: 'Website', prefixIcon: Icons.language, validator: Validators.websiteOptional),
                      AppTextField(controller: controller.instagramCtrl, label: 'Instagram', prefixIcon: Icons.camera_alt_outlined),
                      AppTextField(controller: controller.addressCtrl, label: 'Address', prefixIcon: Icons.location_on, maxLines: 2),
                    ]),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.fromLTRB(16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
                decoration: BoxDecoration(color: AppColors.surface, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, -2))]),
                child: Obx(() => AppGradientButton(
                      label: 'Save Profile',
                      onPressed: controller.saveProfile,
                      isLoading: controller.isSaving.value,
                      icon: Icons.check_circle_outline,
                    )),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 350.ms);
  }

  Widget _section(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title: title),
        ...children,
        const SizedBox(height: 8),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';
import 'package:upi_card_maker/features/settings/settings_controller.dart';
import 'package:upi_card_maker/shared/widgets/common_app_bar.dart';
import 'package:upi_card_maker/shared/widgets/premium_background.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = Get.find<StorageService>();
    return Scaffold(
      appBar: const CommonAppBar(title: 'Settings'),
      body: PremiumBackground(
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            _card(Icons.business, 'Edit Business Profile', controller.editProfile),
            _card(Icons.privacy_tip_outlined, 'Privacy Policy', controller.openPrivacy),
            _card(Icons.description_outlined, 'Terms & Conditions', controller.openTerms),
            _card(Icons.star_outline, 'Rate Us', controller.rateUs),
            _card(Icons.share_outlined, 'Share App', controller.shareApp),
            _card(Icons.feedback_outlined, 'Feedback', controller.feedback),
            Obx(() => _card(
                  Icons.workspace_premium,
                  'Premium',
                  controller.goPremium,
                  subtitle: storage.isPremium.value ? 'Premium Active ✓' : 'Remove ads & watermark',
                  iconColor: storage.isPremium.value ? Colors.amber : AppColors.primary,
                )),
            _card(Icons.info_outline, 'App Version', null, subtitle: controller.appVersion, showChevron: false),
          ],
        ),
      ),
    );
  }

  Widget _card(IconData icon, String title, VoidCallback? onTap, {String? subtitle, Color? iconColor, bool showChevron = true}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: (iconColor ?? AppColors.primary).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: iconColor ?? AppColors.primary, size: 22),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        subtitle: subtitle != null ? Text(subtitle) : null,
        trailing: showChevron ? const Icon(Icons.chevron_right, color: AppColors.textSecondary) : null,
        onTap: onTap,
      ),
    );
  }
}

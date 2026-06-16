import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:upi_card_maker/ads/banner_ad_widget.dart';
import 'package:upi_card_maker/app/routes/app_routes.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/data/models/design_model.dart';
import 'package:upi_card_maker/features/home/home_controller.dart';
import 'package:upi_card_maker/shared/widgets/design_system/animated_action_card.dart';
import 'package:upi_card_maker/shared/widgets/design_system/app_decorations.dart';
import 'package:upi_card_maker/shared/widgets/design_system/app_scaffold.dart';
import 'package:upi_card_maker/shared/widgets/design_system/app_section_header.dart';
import 'package:upi_card_maker/shared/widgets/design_system/premium_header_card.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: controller.showCreateMenu,
        backgroundColor: AppColors.primary,
        elevation: 8,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(AppStrings.createNew, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
      ),
      body: Obx(() {
        final profile = controller.businessRepo.profile.value;
        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: () async => controller.designRepo.loadDesigns(),
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                floating: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                title: const Text(
                  AppStrings.homeTitle,
                  style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w800),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.settings_outlined, color: AppColors.primary),
                    onPressed: controller.goToSettings,
                  ),
                ],
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    PremiumHeaderCard(
                      profile: profile,
                      onEdit: controller.goToProfile,
                      onSetup: controller.goToProfile,
                    ).animate().fadeIn(duration: 420.ms).slideY(begin: -0.06, end: 0),
                    const SizedBox(height: 22),
                    const AppSectionHeader(title: AppStrings.quickActions),
                    LayoutBuilder(
                      builder: (context, c) {
                        return GridView.count(
                          crossAxisCount: 3,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 0.86,
                          children: [
                            AnimatedActionCard(icon: Icons.qr_code_2, label: AppStrings.createUpiQr, color: AppColors.primary, onTap: controller.goToUpiQr, index: 0),
                            AnimatedActionCard(icon: Icons.payment, label: AppStrings.paymentPoster, color: AppColors.secondary, onTap: controller.goToPaymentPoster, index: 1),
                            AnimatedActionCard(icon: Icons.business_center, label: AppStrings.businessCard, color: AppColors.primaryLight, onTap: controller.goToBusinessCard, index: 2),
                            AnimatedActionCard(icon: Icons.chat, label: AppStrings.whatsappQr, color: const Color(0xFF25D366), onTap: controller.goToWhatsappQr, index: 3),
                            AnimatedActionCard(icon: Icons.local_offer, label: AppStrings.offerPoster, color: AppColors.accent, onTap: controller.goToOfferPoster, index: 4),
                            AnimatedActionCard(icon: Icons.folder_open, label: AppStrings.myDesigns, color: AppColors.primaryDark, onTap: controller.goToMyDesigns, index: 5),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 22),
                    AppSectionHeader(
                      title: AppStrings.recentDesigns,
                      trailing: TextButton(onPressed: controller.goToMyDesigns, child: const Text(AppStrings.viewAll)),
                    ),
                    if (controller.recentDesigns.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Text(
                          AppStrings.noDesignsYet,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.textSecondary.withValues(alpha: 0.9)),
                        ),
                      )
                    else
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.18,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: controller.recentDesigns.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 12),
                          itemBuilder: (_, i) => _recentCard(controller.recentDesigns[i], i),
                        ),
                      ),
                    const SizedBox(height: 14),
                    const Center(child: BannerAdWidget()),
                  ]),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _recentCard(DesignModel design, int index) {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.designPreview, arguments: design),
      child: Container(
        width: 136,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppColors.radiusLg),
          border: Border.all(color: AppColors.divider.withValues(alpha: 0.85)),
          boxShadow: AppDecorations.floatingShadow(AppColors.primary),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.auto_awesome, color: AppColors.primary.withValues(alpha: 0.65), size: 22),
            const SizedBox(height: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(design.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
                  Text(design.typeLabel, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                  Text(DateFormat('dd MMM').format(design.createdAt), style: const TextStyle(fontSize: 9.5, color: AppColors.textSecondary)),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: (70 * index).ms).fadeIn().slideX(begin: 0.08, end: 0);
  }
}

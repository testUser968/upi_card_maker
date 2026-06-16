import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/features/premium/premium_controller.dart';
import 'package:upi_card_maker/shared/widgets/app_gradient_button.dart';
import 'package:upi_card_maker/shared/widgets/premium_background.dart';

class PremiumView extends GetView<PremiumController> {
  const PremiumView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PremiumBackground(
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Get.back()),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF3730A3), Color(0xFF6366F1)]),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: AppColors.cardShadowList,
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.workspace_premium, size: 64, color: Colors.amber),
                          const SizedBox(height: 12),
                          const Text(AppStrings.premiumTitle, style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text('Unlock the full design experience', style: TextStyle(color: Colors.white.withValues(alpha: 0.8))),
                        ],
                      ),
                    ).animate().fadeIn().scale(begin: const Offset(0.95, 0.95)),
                    const SizedBox(height: 28),
                    const Text(AppStrings.premiumBenefits, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    _benefit(Icons.water_drop_outlined, 'Remove watermark'),
                    _benefit(Icons.block, 'No ads'),
                    _benefit(Icons.all_inclusive, 'Unlimited exports'),
                    _benefit(Icons.palette, 'Premium colors & layouts'),
                    const SizedBox(height: 24),
                    _planCard(AppStrings.monthlyPlan, '₹99', AppStrings.perMonth, false),
                    const SizedBox(height: 12),
                    _planCard(AppStrings.yearlyPlan, '₹799', AppStrings.perYear, true),
                    const SizedBox(height: 24),
                    Obx(() => AppGradientButton(
                          label: AppStrings.activatePremiumDemo,
                          onPressed: controller.activatePremiumDemo,
                          isLoading: controller.isActivating.value,
                          icon: Icons.verified,
                          gradient: AppColors.accentGradient,
                        )),
                    const SizedBox(height: 12),
                    const Text('Demo only — no real payment required', textAlign: TextAlign.center, style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _benefit(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: AppColors.primary, size: 20)),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }

  Widget _planCard(String title, String price, String period, bool best) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: best ? AppColors.secondary : AppColors.divider, width: best ? 2 : 1),
      ),
      child: Row(
        children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            if (best) Text(AppStrings.bestValue, style: TextStyle(fontSize: 11, color: AppColors.secondary, fontWeight: FontWeight.w600)),
          ])),
          Text('$price$period', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/features/onboarding/onboarding_controller.dart';
import 'package:upi_card_maker/shared/widgets/app_button.dart';
import 'package:upi_card_maker/shared/widgets/design_system/premium_3d_card.dart';
import 'package:upi_card_maker/shared/widgets/premium_background.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnboardingController());
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: PremiumBackground(
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: controller.pageController,
                  onPageChanged: controller.onPageChanged,
                  itemCount: controller.slides.length,
                  itemBuilder: (context, index) {
                    final slide = controller.slides[index];
                    return Padding(
                      padding: const EdgeInsets.all(20),
                      child: Center(
                        child: Premium3DCard(
                          animateIndex: index,
                          accentColor: AppColors.primaryLight,
                          child: SizedBox(
                            width: double.infinity,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(slide['icon'] as IconData,
                                    size: 82, color: AppColors.primary),
                                const SizedBox(height: 16),
                                Text(
                                  slide['title'] as String,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  slide['desc'] as String,
                                  textAlign: TextAlign.center,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ).animate().fadeIn(duration: 250.ms);
                  },
                ),
              ),
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    controller.slides.length,
                    (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: controller.currentPage.value == i ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: controller.currentPage.value == i
                            ? AppColors.primary
                            : AppColors.divider,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.all(20),
                child: AppButton(
                  label: AppStrings.getStarted,
                  onPressed: controller.getStarted,
                  icon: Icons.arrow_forward,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

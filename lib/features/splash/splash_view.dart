import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/features/splash/splash_controller.dart';
import 'package:upi_card_maker/shared/widgets/design_system/app_decorations.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.primary, AppColors.primaryLight],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 106,
                height: 106,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.accentGradient,
                  boxShadow: AppDecorations.depth3D(AppColors.primary, elevation: 24),
                ),
                child: Center(
                  child: Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.18),
                    ),
                    child: const Icon(Icons.qr_code_scanner, size: 58, color: Colors.white),
                  ),
                ),
              )
                  .animate()
                  .fadeIn(duration: 450.ms)
                  .scale(begin: const Offset(0.85, 0.85), end: const Offset(1, 1)),
              const SizedBox(height: 24),
              Text(
                AppStrings.splashTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.4,
                ),
              )
                  .animate()
                  .fadeIn(delay: 120.ms)
                  .slideY(begin: 0.12, end: 0, duration: 450.ms),
              const SizedBox(height: 8),
              Text(
                AppStrings.splashSubtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              )
                  .animate()
                  .fadeIn(delay: 220.ms)
                  .slideY(begin: 0.12, end: 0, duration: 450.ms),
              const SizedBox(height: 40),
              const CircularProgressIndicator(color: Colors.white)
                  .animate()
                  .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1), duration: 900.ms),
            ],
          ),
        ),
      ),
    );
  }
}

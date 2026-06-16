import 'dart:io';

import 'package:flutter/material.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/data/models/business_profile_model.dart';
import 'package:upi_card_maker/shared/widgets/design_system/app_decorations.dart';
import 'package:upi_card_maker/shared/widgets/design_system/app_gradient_button.dart';
import 'package:upi_card_maker/shared/widgets/design_system/premium_badge.dart';

class PremiumHeaderCard extends StatelessWidget {
  final BusinessProfileModel? profile;
  final VoidCallback? onEdit;
  final VoidCallback? onSetup;

  const PremiumHeaderCard({
    super.key,
    this.profile,
    this.onEdit,
    this.onSetup,
  });

  @override
  Widget build(BuildContext context) {
    if (profile == null) return _emptyCard();
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        boxShadow: AppDecorations.depth3D(AppColors.primary, elevation: 20),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onEdit,
          borderRadius: BorderRadius.circular(AppColors.radiusXl),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _logo(profile!),
                const SizedBox(width: 14),
                Expanded(child: _info(profile!)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: AppDecorations.glass(opacity: 0.18, radius: 12),
                  child: const Icon(Icons.edit_outlined, color: Colors.white, size: 18),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _logo(BusinessProfileModel profile) {
    if (profile.logoPath != null && File(profile.logoPath!).existsSync()) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.35), width: 2),
          boxShadow: AppDecorations.floatingShadow(Colors.black),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.file(File(profile.logoPath!), width: 62, height: 62, fit: BoxFit.cover),
        ),
      );
    }
    return Container(
      width: 62,
      height: 62,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
      ),
      child: Center(
        child: Text(
          profile.businessName.isNotEmpty ? profile.businessName[0].toUpperCase() : 'B',
          style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _info(BusinessProfileModel profile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const PremiumBadge(compact: true),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                profile.businessName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '${profile.ownerName} • ${profile.category}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.88), fontSize: 12),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: AppDecorations.glass(opacity: 0.14, radius: 20),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.account_balance_wallet_outlined, color: Colors.white, size: 13),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  profile.upiId,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 11.5),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _emptyCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        border: Border.all(color: AppColors.divider),
        boxShadow: AppColors.cardShadowList,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.storefront_outlined, size: 46, color: AppColors.primary.withValues(alpha: 0.55)),
          const SizedBox(height: 10),
          Text(AppStrings.noProfileYet, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 14),
          AppGradientButton(label: AppStrings.editProfile, onPressed: onSetup, icon: Icons.add, width: 220),
        ],
      ),
    );
  }
}

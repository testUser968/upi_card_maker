import 'dart:io';

import 'package:flutter/material.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/data/models/business_profile_model.dart';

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
    if (profile == null) {
      return _emptyCard(context);
    }
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        boxShadow: AppColors.cardShadowList,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onEdit,
          borderRadius: BorderRadius.circular(AppColors.radiusXl),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                _logo(profile!),
                const SizedBox(width: 16),
                Expanded(child: _info(profile!)),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.edit_outlined, color: Colors.white, size: 20),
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
      return ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.file(File(profile.logoPath!), width: 64, height: 64, fit: BoxFit.cover),
      );
    }
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          profile.businessName.isNotEmpty ? profile.businessName[0].toUpperCase() : 'B',
          style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _info(BusinessProfileModel profile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          profile.businessName,
          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          '${profile.ownerName} • ${profile.category}',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.account_balance_wallet_outlined, color: Colors.white, size: 14),
              const SizedBox(width: 6),
              Text(profile.upiId, style: const TextStyle(color: Colors.white, fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _emptyCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        border: Border.all(color: AppColors.divider),
        boxShadow: AppColors.cardShadowList,
      ),
      child: Column(
        children: [
          Icon(Icons.storefront_outlined, size: 48, color: AppColors.primary.withValues(alpha: 0.6)),
          const SizedBox(height: 12),
          Text(AppStrings.noProfileYet, textAlign: TextAlign.center, style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onSetup,
            icon: const Icon(Icons.add),
            label: const Text(AppStrings.editProfile),
            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
          ),
        ],
      ),
    );
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:upi_card_maker/app/routes/app_routes.dart';
import 'package:upi_card_maker/core/constants/app_colors.dart';
import 'package:upi_card_maker/core/constants/app_constants.dart';
import 'package:upi_card_maker/core/constants/app_strings.dart';
import 'package:upi_card_maker/data/models/design_model.dart';
import 'package:upi_card_maker/features/my_designs/my_designs_controller.dart';
import 'package:upi_card_maker/shared/widgets/common_app_bar.dart';
import 'package:upi_card_maker/shared/widgets/empty_state_view.dart';
import 'package:upi_card_maker/shared/widgets/premium_background.dart';

class MyDesignsView extends GetView<MyDesignsController> {
  const MyDesignsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(title: 'My Designs'),
      body: PremiumBackground(
        child: Column(
          children: [
            TabBar(
              controller: controller.tabController,
              isScrollable: true,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textSecondary,
              indicatorColor: AppColors.primary,
              tabs: controller.tabLabels.map((l) => Tab(text: l)).toList(),
            ),
            Expanded(
              child: Obx(() {
                final allDesigns = controller.designRepo.designs;
                return TabBarView(
                  controller: controller.tabController,
                  children: List.generate(controller.tabs.length, (index) {
                    final type = controller.tabs[index];
                    final designs = type == AppConstants.designTypeAll
                        ? allDesigns.toList()
                        : allDesigns.where((d) => d.designType == type).toList();
                    if (designs.isEmpty) {
                      return EmptyStateView(
                        message: AppStrings.noDesignsYet,
                        description: AppStrings.noDesignsDesc,
                        actionLabel: AppStrings.startCreating,
                        onAction: () => Get.offNamed(AppRoutes.home),
                      );
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: designs.length,
                      itemBuilder: (context, i) => _designCard(designs[i], i),
                    );
                  }),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _designCard(DesignModel design, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppColors.radiusLg),
        border: Border.all(color: AppColors.divider),
        boxShadow: AppColors.cardShadowList,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: _thumbnail(design),
        title: Text(design.title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('${design.typeLabel} • ${DateFormat('dd MMM yyyy').format(design.createdAt)}'),
        trailing: PopupMenuButton<String>(
          onSelected: (value) => _action(value, design),
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'view', child: Text(AppStrings.viewDesign)),
            PopupMenuItem(value: 'share', child: Text(AppStrings.share)),
            PopupMenuItem(value: 'duplicate', child: Text(AppStrings.duplicate)),
            PopupMenuItem(value: 'rename', child: Text(AppStrings.rename)),
            PopupMenuItem(value: 'export', child: Text(AppStrings.exportAgain)),
            PopupMenuItem(value: 'delete', child: Text(AppStrings.delete)),
          ],
        ),
        onTap: () => Get.toNamed(AppRoutes.designPreview, arguments: design),
      ),
    ).animate(delay: (40 * index).ms).fadeIn().slideX(begin: 0.05, end: 0);
  }

  Widget _thumbnail(DesignModel design) {
    if (design.imagePath != null && File(design.imagePath!).existsSync()) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.file(File(design.imagePath!), width: 52, height: 52, fit: BoxFit.cover),
      );
    }
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
      child: const Icon(Icons.image_outlined, color: AppColors.primary),
    );
  }

  void _action(String value, DesignModel design) {
    switch (value) {
      case 'view':
        Get.toNamed(AppRoutes.designPreview, arguments: design);
      case 'share':
        controller.shareDesign(design);
      case 'duplicate':
        controller.duplicateDesign(design);
      case 'rename':
        controller.renameDesign(design);
      case 'export':
        controller.exportAgain(design);
      case 'delete':
        controller.deleteDesign(design);
    }
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/download_service.dart';
import '../../../core/constants/app_colors.dart';
import '../controller/saved_reports_controller.dart';

class SavedReportsScreen extends GetView<SavedReportsController> {
  const SavedReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLightCool,

      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.white,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Saved Reports',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryDark,
              ),
            );
          }

          if (controller.files.isEmpty) {
            return RefreshIndicator(
              onRefresh: () => controller.refreshFiles(),
              color: AppColors.primaryDark,
              child: ListView(
                children: const [
                  SizedBox(height: 120),
                  Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.folder_off_outlined,
                          size: 64,
                          color: AppColors.iconDisabled,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'No saved reports yet',
                          style: TextStyle(
                            color: AppColors.iconDisabled,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Downloaded reports will appear here',
                          style: TextStyle(
                            color: AppColors.iconDisabled,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => controller.refreshFiles(),
            color: AppColors.primaryDark,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: controller.files.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final file = controller.files[index];
                return _SavedReportCard(
                  file: file,
                  onTap: () => controller.openFile(file),
                  onDelete: () => controller.deleteFile(file),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}

// ============================================================
// SAVED REPORT CARD
// ============================================================

class _SavedReportCard extends StatelessWidget {
  final DownloadedFile file;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _SavedReportCard({
    required this.file,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final bool isPdf = file.name.toLowerCase().endsWith('.pdf');
    final bool isExcel = file.name.toLowerCase().endsWith('.xlsx') ||
        file.name.toLowerCase().endsWith('.xls');

    final Color iconBgColor = isExcel
        ? AppColors.surfaceSuccessBadge
        : AppColors.surfaceErrorBadge;

    final Color iconColor = isExcel
        ? AppColors.successLight
        : AppColors.error;

    final IconData icon = isExcel
        ? Icons.table_chart_rounded
        : Icons.description_rounded;

    // Clean up display name (remove extension, replace underscores)
    final displayName = file.name
        .replaceAll('_', ' ')
        .replaceAll('-', ' ')
        .replaceFirst(RegExp(r'\.[^.]+$'), '');

    return Container(
      constraints: const BoxConstraints(minHeight: 80),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // FILE ICON
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 28),
              ),

              const SizedBox(width: 12),

              // FILE INFO
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF20242A),
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${isPdf ? "PDF" : isExcel ? "Excel" : "File"}  •  ${file.sizeDisplay}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textTimestamp,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // ACTIONS
              IconButton(
                onPressed: onTap,
                icon: const Icon(
                  Icons.open_in_new_rounded,
                  size: 22,
                  color: AppColors.primaryDark,
                ),
                tooltip: 'Open',
              ),

              IconButton(
                onPressed: onDelete,
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  size: 22,
                  color: AppColors.error,
                ),
                tooltip: 'Delete',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

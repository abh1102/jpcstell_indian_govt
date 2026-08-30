import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../model/report_model.dart';

class ReportCard extends StatelessWidget {
  final ReportModel report;
  final VoidCallback onDownload;
  final bool isDownloading;
  final double downloadProgress;
  final bool isDownloaded;

  const ReportCard({
    super.key,
    required this.report,
    required this.onDownload,
    this.isDownloading = false,
    this.downloadProgress = 0.0,
    this.isDownloaded = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 118,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.borderSupport,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // ------------------------------------------------
              // FILE ICON
              // ------------------------------------------------

              _FileIcon(
                fileType: report.fileType,
              ),

              const SizedBox(width: 14),

              // ------------------------------------------------
              // REPORT INFO
              // ------------------------------------------------

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      report.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF15191F),
                        fontSize: 15,
                        height: 1.35,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      report.fileSize.isNotEmpty
                          ? '${report.fileType}  •  ${report.fileSize}'
                          : report.fileType,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // ------------------------------------------------
              // DOWNLOAD / DOWNLOADED
              // ------------------------------------------------

              if (isDownloading)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: SizedBox(
                      width: 25,
                      height: 25,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        value: downloadProgress > 0 ? downloadProgress : null,
                        color: AppColors.reportBlue,
                        backgroundColor: AppColors.borderSupport,
                      ),
                    ),
                  ),
                )
              else if (isDownloaded)
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Icon(
                    Icons.check_circle,
                    size: 26,
                    color: AppColors.successLight,
                  ),
                )
              else
                GestureDetector(
                  onTap: onDownload,
                  behavior: HitTestBehavior.opaque,
                  child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(
                      Icons.download_outlined,
                      size: 25,
                      color: Color(0xFF182332),
                    ),
                  ),
                ),
            ],
          ),

          // ------------------------------------------------
          // PROGRESS BAR (shown during download)
          // ------------------------------------------------

          if (isDownloading) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: downloadProgress > 0 ? downloadProgress : null,
                minHeight: 4,
                backgroundColor: AppColors.borderSupport,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.reportBlue),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _FileIcon extends StatelessWidget {
  final String fileType;

  const _FileIcon({
    required this.fileType,
  });

  @override
  Widget build(BuildContext context) {
    final bool isExcel = fileType.toLowerCase() == 'excel';

    final Color backgroundColor = isExcel
        ? AppColors.surfaceSuccessBadge
        : AppColors.surfaceErrorBadge;

    final Color iconColor = isExcel
        ? AppColors.successLight
        : AppColors.error;

    final IconData icon = isExcel
        ? Icons.table_chart_rounded
        : Icons.description_rounded;

    return Container(
      width: 62,
      height: 62,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(
        icon,
        color: iconColor,
        size: 32,
      ),
    );
  }
}

import 'dart:ui';

import '../../../model/report_model.dart';
import 'package:flutter/material.dart';
class ReportCard extends StatelessWidget {
  final ReportModel report;
  final VoidCallback onDownload;

  const ReportCard({
    required this.report,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 118,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFE6EAF0),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // ----------------------------------------------------
          // FILE ICON
          // ----------------------------------------------------

          _FileIcon(
            fileType: report.fileType,
          ),

          const SizedBox(width: 14),

          // ----------------------------------------------------
          // REPORT INFO
          // ----------------------------------------------------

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
                  '${report.fileType}  •  ${report.fileSize}',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // ----------------------------------------------------
          // DOWNLOAD
          // ----------------------------------------------------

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
    final bool isExcel =
        fileType.toLowerCase() == 'excel';

    final Color backgroundColor = isExcel
        ? const Color(0xFFE5F8EF)
        : const Color(0xFFFFE9E7);

    final Color iconColor = isExcel
        ? const Color(0xFF16A866)
        : const Color(0xFFE53935);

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
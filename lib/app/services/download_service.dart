import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

/// Represents a single downloaded file on disk.
class DownloadedFile {
  final String name;
  final String path;
  final int sizeBytes;
  final DateTime lastModified;

  DownloadedFile({
    required this.name,
    required this.path,
    required this.sizeBytes,
    required this.lastModified,
  });

  String get sizeDisplay {
    if (sizeBytes < 1024) return '$sizeBytes B';
    if (sizeBytes < 1024 * 1024) {
      return '${(sizeBytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(sizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}

class DownloadService {
  final Dio _dio = Dio();

  // ── DIRECTORY HELPERS ──────────────────────────────────────

  /// Returns the reports sub-directory inside the app's documents folder.
  Future<Directory> get _reportsDir async {
    final dir = await getApplicationDocumentsDirectory();
    final reportsDir = Directory('${dir.path}/reports');
    if (!await reportsDir.exists()) {
      await reportsDir.create(recursive: true);
    }
    return reportsDir;
  }

  // ── DOWNLOAD ───────────────────────────────────────────────

  /// Downloads a file from [url] into the app's documents directory.
  ///
  /// Files stored in `getApplicationDocumentsDirectory()` are managed by
  /// the OS and automatically removed when the app is uninstalled.
  ///
  /// Returns the local [File] on success, or `null` on failure.
  Future<File?> downloadFile({
    required String url,
    String? fileName,
    void Function(int received, int total)? onProgress,
  }) async {
    try {
      final dir = await _reportsDir;

      // Determine file name from URL if not provided
      final name = fileName ?? _fileNameFromUrl(url);
      final savePath = '${dir.path}/$name';

      if (kDebugMode) {
        print('DownloadService: Downloading to $savePath');
      }

      await _dio.download(
        url,
        savePath,
        onReceiveProgress: onProgress,
        options: Options(
          headers: {
            'Accept': '*/*',
          },
        ),
      );

      final file = File(savePath);

      if (kDebugMode) {
        final exists = await file.exists();
        final size = exists ? await file.length() : 0;
        print('DownloadService: Download complete – $size bytes');
      }

      return file;
    } catch (e) {
      if (kDebugMode) {
        print('========== DOWNLOAD ERROR ==========');
        print('URL: $url');
        print('Error: $e');
        print('====================================');
      }
      return null;
    }
  }

  // ── CHECK ──────────────────────────────────────────────────

  /// Check if a report has already been downloaded.
  Future<bool> isDownloaded(String url) async {
    try {
      final dir = await _reportsDir;
      final name = _fileNameFromUrl(url);
      final file = File('${dir.path}/$name');
      return await file.exists();
    } catch (_) {
      return false;
    }
  }

  // ── LIST ───────────────────────────────────────────────────

  /// Returns all downloaded files in the reports directory, sorted by
  /// last-modified (newest first).
  Future<List<DownloadedFile>> getDownloadedFiles() async {
    try {
      final dir = await _reportsDir;
      final files = dir.listSync().whereType<File>().toList();

      final result = <DownloadedFile>[];

      for (final file in files) {
        final stat = await file.stat();
        result.add(
          DownloadedFile(
            name: file.uri.pathSegments.last,
            path: file.path,
            sizeBytes: stat.size,
            lastModified: stat.modified,
          ),
        );
      }

      // Sort newest first
      result.sort((a, b) => b.lastModified.compareTo(a.lastModified));

      return result;
    } catch (e) {
      if (kDebugMode) {
        print('DownloadService: Error listing files – $e');
      }
      return [];
    }
  }

  // ── DELETE ─────────────────────────────────────────────────

  /// Deletes a single downloaded file by its local path.
  Future<bool> deleteFile(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        if (kDebugMode) {
          print('DownloadService: Deleted $filePath');
        }
        return true;
      }
      return false;
    } catch (e) {
      if (kDebugMode) {
        print('DownloadService: Error deleting file – $e');
      }
      return false;
    }
  }

  // ── HELPERS ────────────────────────────────────────────────

  /// Extracts a file name from a URL.
  String _fileNameFromUrl(String url) {
    final uri = Uri.parse(url);
    final pathSegments = uri.pathSegments;
    if (pathSegments.isNotEmpty) {
      return pathSegments.last;
    }
    return 'download_${DateTime.now().millisecondsSinceEpoch}';
  }
}

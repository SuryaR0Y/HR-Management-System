import 'dart:io';
import 'package:dio/dio.dart';
import 'package:permission_handler/permission_handler.dart';

class FileDownloadManager {
  final String fileName;
  final String pdfUrl;

  FileDownloadManager({required this.fileName, required this.pdfUrl});

  // Request permissions for Android and iOS
  Future<bool> _requestPermission() async {
    try {
      if (Platform.isAndroid) {
        // Android 13+ typically doesn't require storage permissions for Downloads
        if (await _isAndroid13OrAbove()) {
          // Optionally request media permissions for specific file types
          var mediaPermission = await Permission.photos.status;
          if (!mediaPermission.isGranted) {
            mediaPermission = await Permission.photos.request();
          }
          return mediaPermission.isGranted ||
              true; // True if no permission needed
        } else {
          // Android 12 or below: Request storage permissions
          var storagePermission = await Permission.storage.status;
          if (!storagePermission.isGranted) {
            storagePermission = await Permission.storage.request();
          }
          return storagePermission.isGranted;
        }
      } else if (Platform.isIOS) {
        // iOS: No runtime permissions needed for app-specific directories
        // Optionally request Photos permission if saving to Photos
        return true; // Adjust if saving to shared locations like Photos
      }
      return true; // Default for other platforms
    } catch (e) {
      print('Permission request error: $e');
      return false;
    }
  }

  // Helper to check Android version (simplified for this example)
  Future<bool> _isAndroid13OrAbove() async {
    // For production, use device_info_plus to get SDK version
    // Here, assume modern Android for simplicity
    return true; // Replace with actual check if needed
  }

  // Download PDF method with progress callback
  Future<Map<String, dynamic>> downloadPdf({
    void Function(double progress)? onProgress,
  }) async {
    // Request permissions first
    if (!await _requestPermission()) {
      return {
        'success': false,
        'message': 'Permission denied',
        'filePath': null,
      };
    }

    try {
      final dio = Dio();
      Directory? dir;

      // Determine save directory based on platform
      if (Platform.isAndroid) {
        dir = Directory('/storage/emulated/0/Download');
        // Ensure directory exists
        if (!await dir.exists()) {
          dir = await getExternalStorageDirectory();
        }
      } else {
        dir = await getApplicationDocumentsDirectory();
      }

      final savePath = '${dir!.path}/$fileName';

      // Download the file
      await dio.download(
        pdfUrl,
        savePath,
        onReceiveProgress: (received, total) {
          if (total != -1 && onProgress != null) {
            final progress = received / total;
            onProgress(progress);
          }
        },
      );

      return {
        'success': true,
        'message': 'File downloaded successfully',
        'filePath': savePath,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Download failed: $e',
        'filePath': null,
      };
    }
  }
}

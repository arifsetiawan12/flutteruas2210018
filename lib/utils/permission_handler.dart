import 'package:flutter/material.dart';

class PermissionHandler {
  static Future<bool> requestCameraPermission(BuildContext context) async {
    // Untuk mobile_scanner, permission akan ditangani otomatis
    // Tapi kita bisa menambahkan dialog konfirmasi jika diperlukan
    return true;
  }

  static void showPermissionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Izin Kamera'),
        content: const Text(
          'Aplikasi memerlukan izin kamera untuk scan QR Code. '
          'Silakan berikan izin di pengaturan aplikasi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Buka pengaturan aplikasi
            },
            child: const Text('Pengaturan'),
          ),
        ],
      ),
    );
  }
} 
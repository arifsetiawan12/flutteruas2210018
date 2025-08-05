import 'package:flutter/material.dart';

class NetworkUtils {
  static void showNetworkError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error Koneksi: $message'),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Coba Lagi',
          textColor: Colors.white,
          onPressed: () {
            // Implementasi retry logic
          },
        ),
      ),
    );
  }

  static void showSuccessMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  static bool isNetworkError(String error) {
    return error.contains('SocketException') ||
           error.contains('Connection refused') ||
           error.contains('Failed host lookup') ||
           error.contains('Network is unreachable');
  }
} 
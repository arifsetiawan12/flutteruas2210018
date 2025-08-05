class AppConfig {
  // API Configuration
  static const String baseUrl = 'http://127.0.0.1:8000';
  static const String apiEndpoint = '/api/uas2210018';
  
  // App Configuration
  static const String appName = 'QR Code Mahasiswa';
  static const String appVersion = '1.0.0';
  
  // QR Code Configuration
  static const int qrCodeSize = 200;
  static const String qrCodeVersion = 'auto';
  
  // UI Configuration
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 8.0;
  
  // Colors
  static const int primaryColor = 0xFF2196F3; // Blue
  static const int successColor = 0xFF4CAF50; // Green
  static const int errorColor = 0xFFF44336;   // Red
  static const int warningColor = 0xFFFF9800; // Orange
  
  // Timeouts
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000;    // 30 seconds
  
  // Validation
  static const int maxNameLength = 255;
  static const int maxNobpLength = 255;
  
  // Messages
  static const String successMessage = 'Data berhasil ditambahkan!';
  static const String errorMessage = 'Terjadi kesalahan. Silakan coba lagi.';
  static const String networkErrorMessage = 'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.';
  static const String permissionErrorMessage = 'Aplikasi memerlukan izin kamera untuk scan QR Code.';
} 
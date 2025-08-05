import 'dart:convert';
import '../config/app_config.dart';

class Validators {
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nama tidak boleh kosong';
    }
    if (value.length > AppConfig.maxNameLength) {
      return 'Nama terlalu panjang (maksimal ${AppConfig.maxNameLength} karakter)';
    }
    return null;
  }

  static String? validateNobp(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nomor BP tidak boleh kosong';
    }
    if (value.length > AppConfig.maxNobpLength) {
      return 'Nomor BP terlalu panjang (maksimal ${AppConfig.maxNobpLength} karakter)';
    }
    return null;
  }

  static bool isValidQRData(String data) {
    try {
      final Map<String, dynamic> jsonData = json.decode(data);
      return jsonData.containsKey('nama') && 
             jsonData.containsKey('nobp') &&
             jsonData['nama'] is String &&
             jsonData['nobp'] is String;
    } catch (e) {
      return false;
    }
  }
} 
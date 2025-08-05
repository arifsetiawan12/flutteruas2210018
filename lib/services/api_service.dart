import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/student.dart';
import '../utils/network_utils.dart';
import '../config/app_config.dart';
import '../utils/logger.dart';

class ApiService {
  static const String baseUrl = '${AppConfig.baseUrl}${AppConfig.apiEndpoint}';

  // Get all students
  static Future<List<Student>> getStudents() async {
    try {
      Logger.info('Fetching students from API...');
      final response = await http.get(Uri.parse(baseUrl));
      
      Logger.debug('Response status: ${response.statusCode}');
      Logger.debug('Response body: ${response.body}');
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data['success']) {
          List<dynamic> studentsJson = data['data'];
          final students = studentsJson.map((json) => Student.fromJson(json)).toList();
          Logger.success('Successfully fetched ${students.length} students');
          return students;
        }
      }
      throw Exception('Gagal mengambil data');
    } catch (e) {
      Logger.error('Error fetching students', e);
      if (NetworkUtils.isNetworkError(e.toString())) {
        throw Exception('Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
      }
      throw Exception('Error: $e');
    }
  }

  // Create new student
  static Future<Student> createStudent(String nama, String nobp) async {
    try {
      Logger.info('Creating new student: $nama ($nobp)');
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'nama': nama,
          'nobp': nobp,
        }),
      );

      Logger.debug('Response status: ${response.statusCode}');
      Logger.debug('Response body: ${response.body}');

      if (response.statusCode == 201) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data['success']) {
          final student = Student.fromJson(data['data']);
          Logger.success('Successfully created student: ${student.nama}');
          return student;
        }
      }
      throw Exception('Gagal menambahkan data');
    } catch (e) {
      Logger.error('Error creating student', e);
      if (NetworkUtils.isNetworkError(e.toString())) {
        throw Exception('Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
      }
      throw Exception('Error: $e');
    }
  }

  // Get student by ID
  static Future<Student> getStudent(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/$id'));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data['success']) {
          return Student.fromJson(data['data']);
        }
      }
      throw Exception('Data tidak ditemukan');
    } catch (e) {
      if (NetworkUtils.isNetworkError(e.toString())) {
        throw Exception('Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
      }
      throw Exception('Error: $e');
    }
  }

  // Update student
  static Future<Student> updateStudent(int id, String nama, String nobp) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/$id'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'nama': nama,
          'nobp': nobp,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data['success']) {
          return Student.fromJson(data['data']);
        }
      }
      throw Exception('Gagal memperbarui data');
    } catch (e) {
      if (NetworkUtils.isNetworkError(e.toString())) {
        throw Exception('Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
      }
      throw Exception('Error: $e');
    }
  }

  // Delete student
  static Future<bool> deleteStudent(int id) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/$id'));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return data['success'];
      }
      throw Exception('Gagal menghapus data');
    } catch (e) {
      if (NetworkUtils.isNetworkError(e.toString())) {
        throw Exception('Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
      }
      throw Exception('Error: $e');
    }
  }
} 
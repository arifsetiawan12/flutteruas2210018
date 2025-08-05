import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/student.dart';

class ApiService {
  static const String baseUrl = 'http://172.20.10.2:8000/api/uas2210018';

  // Get all students
  static Future<List<Student>> getStudents() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data['success']) {
          List<dynamic> studentsJson = data['data'];
          return studentsJson.map((json) => Student.fromJson(json)).toList();
        }
      }
      throw Exception('Gagal mengambil data');
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Create new student
  static Future<Student> createStudent(String nama, String nobp) async {
    try {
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

      if (response.statusCode == 201) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data['success']) {
          return Student.fromJson(data['data']);
        }
      }
      throw Exception('Gagal menambahkan data');
    } catch (e) {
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
      throw Exception('Error: $e');
    }
  }
} 
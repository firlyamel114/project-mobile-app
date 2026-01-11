import 'dart:typed_data'; // Penting untuk Uint8List
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http_parser/http_parser.dart'; 

class AuthService {
  final Dio _dio = Dio();

  // Ganti sesuai IP laptopmu jika running di HP. Gunakan localhost untuk Chrome.
  final String baseUrl = "http://localhost:8080/api";

  // --- FUNGSI LOGIN ---
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      Response response = await _dio.post(
        "$baseUrl/login",
        data: {"email": email, "password": password},
      );

      if (response.data['status'] == true) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString(
          'user_id',
          response.data['data']['id'].toString(),
        );
        await prefs.setString(
          'role_id',
          response.data['data']['role_id'].toString(),
        );
        await prefs.setString('username', response.data['data']['username']);
      }

      return response.data;
    } on DioException catch (e) {
      return e.response?.data ??
          {"status": false, "message": "Terjadi kesalahan koneksi"};
    }
  }

  // --- FUNGSI REGISTER MAHASISWA ---
  Future<Map<String, dynamic>> registerMahasiswa(
    String username,
    String email,
    String password,
  ) async {
    try {
      Response response = await _dio.post(
        "$baseUrl/register",
        data: {
          "username": username,
          "email": email,
          "password": password,
          "role_id": 3, 
        },
      );
      return response.data;
    } on DioException catch (e) {
      return e.response?.data ??
          {"status": false, "message": "Gagal registrasi"};
    }
  }

  // --- FUNGSI REGISTER ADMIN UKM (FIXED UNTUK WEB & MOBILE) ---
  Future<Map<String, dynamic>> registerAdminUkm({
    required String username,
    required String email,
    required String password,
    required String namaUkm,
    required String deskripsi,
    required XFile xFile, // Kita ubah parameter menjadi XFile
  }) async {
    try {
      // 1. Baca bytes gambar (Ini langkah krusial agar jalan di Chrome)
      Uint8List imageBytes = await xFile.readAsBytes();

      // 2. Bungkus data ke FormData
      FormData formData = FormData.fromMap({
        "username": username,
        "email": email,
        "password": password,
        "role_id": 2, 
        "nama_ukm": namaUkm,
        "deskripsi": deskripsi,
        "logo": MultipartFile.fromBytes(
          imageBytes,
          filename: xFile.name,
          contentType: MediaType("image", "jpeg"), // Menentukan tipe file
        ),
      });

      Response response = await _dio.post(
        "$baseUrl/register",
        data: formData,
      );

      return response.data;
    } on DioException catch (e) {
      return e.response?.data ??
          {"status": false, "message": "Gagal registrasi Admin"};
    }
  }
}
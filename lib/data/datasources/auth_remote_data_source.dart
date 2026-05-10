import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/auth_model.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  // Gunakan URL Railway terbaru dari teman kamu
  final String baseUrl = "https://backend-marketingapi.up.railway.app/api/v1";

  // 1. FUNGSI LOGIN (Menggunakan format x-www-form-urlencoded)
  Future<AuthModel> login(String username, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/auth/login"),
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'grant_type': 'password',
        'username': username,
        'password': password,
      },
    );

    if (response.statusCode == 200) {
      return AuthModel.fromJson(jsonDecode(response.body));
    } else {
      // Jika error, kita ambil pesan dari API teman kamu
      final errorData = jsonDecode(response.body);
      throw Exception(errorData['detail'] ?? "Gagal Login");
    }
  }

  // 2. FUNGSI AMBIL PROFIL (Menggunakan Bearer Token)
  Future<UserModel> getProfile(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/auth/users"),
      headers: {
        'accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Gagal mengambil data profil");
    }
  }
}
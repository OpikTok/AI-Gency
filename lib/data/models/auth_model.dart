import '../../domain/entities/auth_entity.dart';

class AuthModel extends AuthEntity {
  AuthModel({
    required String accessToken,
    required String tokenType,
    String? username,
  }) : super(
          accessToken: accessToken,
          tokenType: tokenType,
          username: username,
        );

  // Fungsi untuk mengubah JSON dari API menjadi Object Model
  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      // Sesuaikan key ini dengan hasil dari Postman/API teman Anda
      accessToken: json['access_token'] ?? '',
      tokenType: json['token_type'] ?? 'Bearer',
      username: json['username'], 
    );
  }

  // Fungsi untuk mengubah Object menjadi JSON (jika diperlukan)
  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'token_type': tokenType,
      'username': username,
    };
  }
}
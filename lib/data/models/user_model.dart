import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required int id,
    required String username,
    required String email,
    required String business,
    required String domicile,
  }) : super(
          id: id,
          username: username,
          email: email,
          business: business,
          domicile: domicile,
        );

  // Mapping dari JSON (API) ke Object Dart
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      business: json['business'],
      domicile: json['domicile'],
    );
  }

  // Mapping dari Object Dart ke JSON (untuk dikirim ke API)
  Map<String, dynamic> toJson() {
    return {
      "username": username,
      "email": email,
      "business": business,
      "domicile": domicile,
    };
  }
}
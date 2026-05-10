import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(String username, String password);
  Future<void> register(Map<String, dynamic> userData);
  Future<void> logout();
  Future<UserEntity> getProfile(); // Untuk fitur Manajemen Profil (Read)
}
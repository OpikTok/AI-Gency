
import '../repositories/auth_repository.dart';
import '../entities/user_entity.dart';
class LoginUser {
  final AuthRepository repository;

  LoginUser(this.repository);

  // Fungsi untuk menjalankan logika login
 // Ganti AuthEntity menjadi UserEntity agar sinkron dengan Repository
Future<UserEntity> execute(String username, String password) {
  return repository.login(username, password);
}
}
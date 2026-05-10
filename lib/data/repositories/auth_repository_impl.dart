import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../../domain/entities/user_entity.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
Future<UserEntity> login(String username, String password) async {
  // 1. Ambil model auth dari API
  final authModel = await remoteDataSource.login(username, password);
  
  // 2. Gunakan properti accessToken (String) untuk ambil data User
  // Tambahkan .accessToken di belakang variabel token
  return await remoteDataSource.getProfile(authModel.accessToken); 
}
  @override
  Future<void> logout() async {
    // Logika menghapus token dari local storage [cite: 19]
  }
  
@override
  Future<UserEntity> getProfile() async {
    // Karena kontraknya tidak minta parameter, kita ambil token dari tempat lain 
    // atau biarkan kosong dulu jika hanya untuk memenuhi syarat override.
    // Tapi agar nyambung dengan remoteDataSource:
    return await remoteDataSource.getProfile("token_disini"); 
  
  }

  // 3. Fungsi Register
  @override
  Future<void> register(Map<String, dynamic> userData) async {
    // panggil remoteDataSource.register jika sudah ada
  }
}
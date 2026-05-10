import 'package:flutter/material.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_user.dart'; // Import Use Case

class AuthProvider with ChangeNotifier {
  final LoginUser loginUser; // Gunakan Use Case

  AuthProvider({required this.loginUser});

  UserEntity? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserEntity? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Panggil execute dari Use Case
      _user = await loginUser.execute(username, password);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
  
  // ... fungsi logout tetap sama
  // Di dalam class AuthProvider
void logout() {
  _user = null; // Menghapus data user yang login
  notifyListeners();
}
}
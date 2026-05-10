import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import lapisan Data
import 'data/datasources/auth_remote_data_source.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'package:aigoncly/domain/usecases/login_user.dart';
// Import lapisan Presentation (Provider & Screen)
import 'presentation/providers/auth_provider.dart';
import 'presentation/screens/login_screen.dart'; // Nanti kita buat file ini




void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Kita bungkus MaterialApp dengan MultiProvider agar "Otak" aplikasi aktif
    return MultiProvider(
      providers: [
       // Di dalam MultiProvider atau ChangeNotifierProvider di main.dart
ChangeNotifierProvider(
  create: (context) => AuthProvider(
    loginUser: LoginUser(
      AuthRepositoryImpl(
        AuthRemoteDataSource(), // Hapus teks 'remoteDataSource:' di sini
      ),
    ),
  ),
),
      ],
      child: MaterialApp(
        title: 'AiGoncy',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00A86B)), // Warna Hijau AiGoncy
          useMaterial3: true,
        ),
        // Halaman pertama yang dibuka adalah LoginScreen
        home: const LoginScreen(), 
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/custom_text_field.dart';
import 'main_navigation_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  bool isRemember = false;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFDCE7DB),
              Color(0xFFA9D0A9),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 18,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // BACK BUTTON
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.45),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Color(0xFF35B56A),
                      size: 18,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),

                const SizedBox(height: 24),

                // TITLE
                const Padding(
                  padding: EdgeInsets.only(left: 4),
                  child: Text(
                    "LOGIN",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF3D3D4E),
                      letterSpacing: 1,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // EMAIL
                _buildLabel("Email"),
                _buildTextField(
                  child: CustomTextField(
                    controller: _usernameController,
                    label: "Masukkan email",
                  ),
                ),

                const SizedBox(height: 20),

                // PASSWORD
                _buildLabel("Password"),
                _buildTextField(
                  child: CustomTextField(
                    controller: _passwordController,
                    label: "Masukkan password",
                    isPassword: true,
                  ),
                ),

                const SizedBox(height: 10),

                // REMEMBER & FORGOT
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 22,
                          height: 22,
                          child: Checkbox(
                            value: isRemember,
                            activeColor:
                                const Color(0xFF35B56A),
                            side: const BorderSide(
                              color: Color(0xFF35B56A),
                              width: 1.2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(5),
                            ),
                            onChanged: (value) {
                              setState(() {
                                isRemember = value!;
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          "Ingat Saya",
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF4B5563),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: const Text(
                        "Lupa Password ?",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF3D3D4E),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // LOGIN BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          const Color(0xFF41B96F),
                      elevation: 8,
                      shadowColor:
                          const Color(0xFF41B96F)
                              .withOpacity(0.30),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(35),
                      ),
                    ),
                    onPressed: () async {
                      final success =
                          await authProvider.login(
                        _usernameController.text,
                        _passwordController.text,
                      );

                      if (success) {
                        if (!mounted) return;

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const MainNavigationScreen(),
                          ),
                        );
                      } else {
                        if (!mounted) return;

                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          SnackBar(
                            behavior:
                                SnackBarBehavior.floating,
                            backgroundColor:
                                Colors.redAccent,
                            content: Text(
                              authProvider.errorMessage ??
                                  'Login Gagal',
                            ),
                          ),
                        );
                      }
                    },
                    child: authProvider.isLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          )
                        : const Text(
                            "Masuk Akun",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 30),

                // DIVIDER
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: Colors.grey.shade400,
                        thickness: 1,
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 14,
                      ),
                      child: Text(
                        "Atau",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: Colors.grey.shade400,
                        thickness: 1,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // GOOGLE BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor:
                          Colors.white.withOpacity(0.75),
                      side: const BorderSide(
                        color: Color(0xFF41B96F),
                        width: 1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(35),
                      ),
                    ),
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Image.network(
                          'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_Secondary_Logo.svg/512px-Google_Secondary_Logo.svg.png',
                          height: 22,
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          "Login Google",
                          style: TextStyle(
                            color: Color(0xFF35B56A),
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // REGISTER
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Belum Punya Akun? ",
                        style: TextStyle(
                          fontSize: 15,
                          color: Color(0xFF3D3D4E),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const RegisterScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          "Registrasi",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // LABEL
  Widget _buildLabel(String text) {
    return Padding(
      padding:
          const EdgeInsets.only(left: 5, bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF35B56A),
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  // TEXTFIELD CONTAINER
  Widget _buildTextField({
    required Widget child,
  }) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(35),
        color: Colors.white.withOpacity(0.88),
        border: Border.all(
          color: const Color(0xFF41B96F),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(35),
        child: child,
      ),
    );
  }
}
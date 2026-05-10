class AuthEntity {
  final String accessToken;
  final String tokenType;
  // Anda bisa menambah field lain jika API mengirimkan data user saat login
  final String? username; 

  AuthEntity({
    required this.accessToken,
    required this.tokenType,
    this.username,
  });
}
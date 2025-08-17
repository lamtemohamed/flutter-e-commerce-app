class UserLogin {
  final String accessToken;
  final String refreshToken;
  final List<String> roles;
  final int userId;

  UserLogin({
    required this.accessToken,
    required this.refreshToken,
    required this.roles,
    required this.userId,
  });

  factory UserLogin.fromJson(Map<String, dynamic> json) {
    return UserLogin(
      accessToken: json['access'],
      refreshToken: json['refresh'],
      roles: List<String>.from(json['roles']),
      userId: json['user_id'], // <-- important
    );
  }
}

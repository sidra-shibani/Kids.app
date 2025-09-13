class RegisterRequestModel {
  final String username;
  final String email;
  final String password;
  final String password_confirmation;
  final String userType;

  RegisterRequestModel({
    required this.password_confirmation,
    required this.username,
    required this.email,
    required this.password,
    required this.userType,
  });

  Map<String, dynamic> toJson() {
    final data = {
      'username': username,
      'email': email,
      'password': password,
      "password_confirmation": password_confirmation,
      'user_type': userType,
    };

    return data;
  }

  factory RegisterRequestModel.fromJson(Map<String, dynamic> json) {
    return RegisterRequestModel(
      password_confirmation: json['password_confirmation'],
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      userType: json['user_type'],
    );
  }

  @override
  String toString() {
    return 'RegisterRequestModel(username: $username, email: $email, password: $password,confirmpassword:$password_confirmation)';
  }
}

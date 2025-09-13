class UsernameResponse {
  final UsernameData data;
  final String message;
  final int code;

  UsernameResponse({
    required this.data,
    required this.message,
    required this.code,
  });

  factory UsernameResponse.fromJson(Map<String, dynamic> json) {
    return UsernameResponse(
      data: UsernameData.fromJson(json['data']),
      message: json['message'],
      code: json['code'],
    );
  }
}

class UsernameData {
  final String username;

  UsernameData({required this.username});

  factory UsernameData.fromJson(Map<String, dynamic> json) {
    return UsernameData(username: json['username']);
  }
}

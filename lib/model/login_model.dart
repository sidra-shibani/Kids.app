import 'dart:convert';

class User {
  int id;
  String username;
  String email;
  DateTime? emailVerifiedAt;
  int isApproved;
  String? socialId;
  String? socialType;
  DateTime createdAt;
  DateTime updatedAt;
  List<String> roles;
  List<String> permissions;
  String token;

  User({
    required this.id,
    required this.username,
    required this.email,
    this.emailVerifiedAt,
    required this.isApproved,
    this.socialId,
    this.socialType,
    required this.createdAt,
    required this.updatedAt,
    required this.roles,
    required this.permissions,
    required this.token,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      emailVerifiedAt: json['email_verified_at'] != null
          ? DateTime.tryParse(json['email_verified_at'])
          : null,
      isApproved: json['is_approved'],
      socialId: json['social_id'],
      socialType: json['social_type'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      roles: List<String>.from(json['roles'] ?? []),
      permissions: List<String>.from(json['permissions'] ?? []),
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'email_verified_at': emailVerifiedAt?.toIso8601String(),
      'is_approved': isApproved,
      'social_id': socialId,
      'social_type': socialType,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'roles': roles,
      'permissions': permissions,
      'token': token,
    };
  }
}

class UserResponse {
  List<User> data;
  String message;
  int code;

  UserResponse({required this.data, required this.message, required this.code});

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    var dataField = json['data'];

    List<User> userList;

    if (dataField is List) {
      userList = dataField.map((user) => User.fromJson(user)).toList();
    } else if (dataField is Map<String, dynamic>) {
      userList = [User.fromJson(dataField)];
    } else {
      throw Exception("Unexpected format for 'data' field in UserResponse.");
    }

    return UserResponse(
      data: userList,
      message: json['message'],
      code: json['code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map((user) => user.toJson()).toList(),
      'message': message,
      'code': code,
    };
  }
}

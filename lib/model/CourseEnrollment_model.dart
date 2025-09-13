class CourseEnrollmentResponse {
  final EnrollmentData? data;
  final String message;
  final int code;

  CourseEnrollmentResponse({
    required this.data,
    required this.message,
    required this.code,
  });

  factory CourseEnrollmentResponse.fromJson(Map<String, dynamic> json) {
    return CourseEnrollmentResponse(
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? EnrollmentData.fromJson(json['data'])
          : null,
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'data': data?.toJson(), 'message': message, 'code': code};
  }
}

class EnrollmentData {
  final Course course;
  final Wallet wallet;
  final User user;

  EnrollmentData({
    required this.course,
    required this.wallet,
    required this.user,
  });

  factory EnrollmentData.fromJson(Map<String, dynamic> json) {
    return EnrollmentData(
      course: Course.fromJson(json['course'] ?? {}),
      wallet: Wallet.fromJson(json['wallet'] ?? {}),
      user: User.fromJson(json['user'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'course': course.toJson(),
      'wallet': wallet.toJson(),
      'user': user.toJson(),
    };
  }
}

class Course {
  final int id;
  final String courseName;
  final String description;
  final double price;
  final DateTime startDate;
  final DateTime endDate;
  final int userId;
  final int categoryId;

  Course({
    required this.id,
    required this.courseName,
    required this.description,
    required this.price,
    required this.startDate,
    required this.endDate,
    required this.userId,
    required this.categoryId,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] ?? 0,
      courseName: json['course_name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      startDate: DateTime.tryParse(json['start_date'] ?? '') ?? DateTime(1970),
      endDate: DateTime.tryParse(json['end_date'] ?? '') ?? DateTime(1970),
      userId: json['user_id'] ?? 0,
      categoryId: json['category_id'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'course_name': courseName,
      'description': description,
      'price': price,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate.toIso8601String(),
      'user_id': userId,
      'category_id': categoryId,
    };
  }
}

class Wallet {
  final int id;
  final double balance;

  Wallet({required this.id, required this.balance});

  factory Wallet.fromJson(Map<String, dynamic> json) {
    return Wallet(
      id: json['id'] ?? 0,
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'balance': balance};
  }
}

class User {
  final int id;
  final String username;
  final String email;

  User({required this.id, required this.username, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'username': username, 'email': email};
  }
}

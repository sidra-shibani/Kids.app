import 'dart:convert';

class Course {
  int id;
  String courseName;
  String description;
  String poster;
  double rating;
  double price;
  String status;
  int isPaid;
  DateTime startDate;
  DateTime endDate;
  int userId;
  int categoryId;
  DateTime createdAt;
  DateTime updatedAt;

  Course({
    required this.id,
    required this.courseName,
    required this.description,
    required this.poster,
    required this.rating,
    required this.price,
    required this.status,
    required this.isPaid,
    required this.startDate,
    required this.endDate,
    required this.userId,
    required this.categoryId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] ?? 0,
      courseName: json['course_name'] ?? '',
      description: json['description'] ?? '',
      poster: json['poster'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] ?? '',
      isPaid: json['is_paid'] ?? 0,
      startDate: DateTime.tryParse(json['start_date'] ?? '') ?? DateTime(1970),
      endDate: DateTime.tryParse(json['end_date'] ?? '') ?? DateTime(1970),
      userId: json['user_id'] ?? 0,
      categoryId: json['category_id'] ?? 0,
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime(1970),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime(1970),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'course_name': courseName,
      'description': description,
      'poster': poster,
      'rating': rating,
      'price': price,
      'status': status,
      'is_paid': isPaid,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate.toIso8601String(),
      'user_id': userId,
      'category_id': categoryId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}

class CourseResponse {
  List<Course> data;
  String message;
  int code;

  CourseResponse({
    required this.data,
    required this.message,
    required this.code,
  });

  factory CourseResponse.fromJson(Map<String, dynamic> json) {
    var list = (json['data'] as List?) ?? [];
    List<Course> coursesList = list
        .map((course) => Course.fromJson(course as Map<String, dynamic>))
        .toList();

    return CourseResponse(
      data: coursesList,
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map((course) => course.toJson()).toList(),
      'message': message,
      'code': code,
    };
  }
}

void main() {
  String jsonResponse = '''{
    "data": [
        {
            "id": 2,
            "course_name": "Ut est in non.",
            "description": "Reiciendis aut aspernatur magnam placeat.",
            "poster": "Quaerat dolorem occaecati.",
            "rating": 3.6,
            "price": 466207.4,
            "status": "published",
            "is_paid": 0,
            "start_date": "2025-08-26",
            "end_date": "2025-09-23",
            "user_id": 8,
            "category_id": 12,
            "created_at": "2025-08-30T10:34:32.000000Z",
            "updated_at": "2025-08-30T10:34:32.000000Z"
        },
        {
            "id": 4,
            "course_name": "Harum inventore sed aliquam.",
            "description": "Consequatur a ratione quia ducimus.",
            "poster": "Et et aut commodi.",
            "rating": 4.9,
            "price": 409418,
            "status": "published",
            "is_paid": 0,
            "start_date": "2025-08-24",
            "end_date": "2025-09-04",
            "user_id": 10,
            "category_id": 14,
            "created_at": "2025-08-30T10:34:32.000000Z",
            "updated_at": "2025-08-30T10:34:32.000000Z"
        }
    ],
    "message": "Active courses retrieved successfully",
    "code": 200
  }''';

  Map<String, dynamic> jsonMap = jsonDecode(jsonResponse);
  CourseResponse response = CourseResponse.fromJson(jsonMap);

  print('Message: ${response.message}');
  print('Courses Count: ${response.data.length}');
  print('First Course Name: ${response.data.first.courseName}');
}

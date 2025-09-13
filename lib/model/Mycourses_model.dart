class MyCoursesResponse {
  final List<MyCourses> data;
  final String message;
  final int code;

  MyCoursesResponse({
    required this.data,
    required this.message,
    required this.code,
  });

  factory MyCoursesResponse.fromJson(Map<String, dynamic> json) {
    return MyCoursesResponse(
      data: (json['data'] as List<dynamic>? ?? [])
          .map((item) => MyCourses.fromJson(item as Map<String, dynamic>))
          .toList(),
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }
}

class MyCourses {
  final int id;
  final String courseName;
  final String description;
  final String poster;
  final double rating;
  final double price;
  final String status;
  final int isPaid;
  final DateTime startDate;
  final DateTime endDate;
  final int userId;
  final int categoryId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Pivot? pivot;

  MyCourses({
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
    this.pivot,
  });

  factory MyCourses.fromJson(Map<String, dynamic> json) {
    return MyCourses(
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
      pivot: json['pivot'] != null
          ? Pivot.fromJson(json['pivot'] as Map<String, dynamic>)
          : null,
    );
  }
}

class Pivot {
  final int userId;
  final int courseId;
  final int isCompleted;
  final int? certificateId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Pivot({
    required this.userId,
    required this.courseId,
    required this.isCompleted,
    this.certificateId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Pivot.fromJson(Map<String, dynamic> json) {
    return Pivot(
      userId: json['user_id'] ?? 0,
      courseId: json['course_id'] ?? 0,
      isCompleted: json['is_completed'] ?? 0,
      certificateId: json['certificate_id'],
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime(1970),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '') ?? DateTime(1970),
    );
  }
}

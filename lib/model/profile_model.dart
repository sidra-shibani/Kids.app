class ProfileResponse {
  final ProfileData data;
  final String message;
  final int code;

  ProfileResponse({
    required this.data,
    required this.message,
    required this.code,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    return ProfileResponse(
      data: ProfileData.fromJson(json['data'] ?? {}),
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }
}

class ProfileData {
  final int id;
  final String username;
  final String email;
  final int isApproved;
  final int courseCount;
  final ProfileDetails? profileDetails;
  final List<Course> courses;
  final List<dynamic> academicCertificates;

  ProfileData({
    required this.id,
    required this.username,
    required this.email,
    required this.isApproved,
    required this.courseCount,
    this.profileDetails,
    required this.courses,
    required this.academicCertificates,
  });

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    return ProfileData(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      isApproved: json['is_approved'] ?? 0,
      courseCount: json['course_count'] ?? 0,
      profileDetails: json['profile_details'] != null
          ? ProfileDetails.fromJson(json['profile_details'])
          : null,
      courses: (json['courses'] as List<dynamic>? ?? [])
          .map((course) => Course.fromJson(course))
          .toList(),
      academicCertificates: json['academic_certificates'] ?? [],
    );
  }
}

class ProfileDetails {
  final int id;
  final String? firstName;
  final String? lastName;
  final String? dateOfBirth;
  final String? phoneNumber;
  final String? profilePhoto;
  final int userId;

  ProfileDetails({
    required this.id,
    this.firstName,
    this.lastName,
    this.dateOfBirth,
    this.phoneNumber,
    this.profilePhoto,
    required this.userId,
  });
  factory ProfileDetails.fromJson(Map<String, dynamic> json) {
    return ProfileDetails(
      id: json['id'] ?? 0,
      firstName: json['first_name'],
      lastName: json['last_name'],
      dateOfBirth: json['date_of_birth'],
      phoneNumber: json['phone_number'],
      profilePhoto: json['profile_photo'],
      userId: json['user_id'] ?? 0,
    );
  }
}

class Course {
  final int id;
  final String courseName;
  final String description;
  final String poster;
  final double rating;
  final double price;
  final String status;
  final int isPaid;
  final String startDate;
  final String endDate;
  final int userId;
  final int categoryId;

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
      startDate: json['start_date'] ?? '',
      endDate: json['end_date'] ?? '',
      userId: json['user_id'] ?? 0,
      categoryId: json['category_id'] ?? 0,
    );
  }
}

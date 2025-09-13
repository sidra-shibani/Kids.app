class CategoryResponse {
  final String status;
  final String message;
  final List<Category> data;
  final int code;

  CategoryResponse({
    required this.status,
    required this.message,
    required this.data,
    required this.code,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      data: List<Category>.from(
        json['data'].map((item) => Category.fromJson(item)),
      ),
      code: json['code'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': List<dynamic>.from(data.map((category) => category.toJson())),
      'code': code,
    };
  }
}

class Category {
  final int id;
  final String categoryName;

  Category({required this.id, required this.categoryName});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? 0,
      categoryName: json['category_name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'category_name': categoryName};
  }
}

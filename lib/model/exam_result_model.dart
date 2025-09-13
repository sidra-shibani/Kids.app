class ExamResultData {
  final int totalQuestions;
  final int correctAnswers;
  final double percentage;

  ExamResultData({
    required this.totalQuestions,
    required this.correctAnswers,
    required this.percentage,
  });

  factory ExamResultData.fromJson(Map<String, dynamic> json) {
    return ExamResultData(
      totalQuestions: json['total_questions'] ?? 0,
      correctAnswers: json['correct_answers'] ?? 0,
      percentage: (json['percentage'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_questions': totalQuestions,
      'correct_answers': correctAnswers,
      'percentage': percentage,
    };
  }
}

class ExamResultResponse {
  final ExamResultData data;
  final String message;
  final int code;

  ExamResultResponse({
    required this.data,
    required this.message,
    required this.code,
  });

  factory ExamResultResponse.fromJson(Map<String, dynamic> json) {
    return ExamResultResponse(
      data: ExamResultData.fromJson(json['data'] ?? {}),
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'data': data.toJson(), 'message': message, 'code': code};
  }
}

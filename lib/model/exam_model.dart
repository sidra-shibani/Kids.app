class ExamResponse {
  final List<Exam> data;
  final String message;
  final int code;

  ExamResponse({required this.data, required this.message, required this.code});

  factory ExamResponse.fromJson(Map<String, dynamic> json) {
    return ExamResponse(
      data: (json['data'] as List).map((e) => Exam.fromJson(e)).toList(),
      message: json['message'],
      code: json['code'],
    );
  }

  Map<String, dynamic> toJson() => {
    'data': data.map((e) => e.toJson()).toList(),
    'message': message,
    'code': code,
  };
}

class Exam {
  final int id;
  final String title;
  final String description;
  final String examMode;
  final int? videoId;
  final int? durationMinutes;
  final String courseName;
  final List<Question> questions;

  Exam({
    required this.id,
    required this.title,
    required this.description,
    required this.examMode,
    required this.videoId,
    required this.durationMinutes,
    required this.courseName,
    required this.questions,
  });

  factory Exam.fromJson(Map<String, dynamic> json) {
    return Exam(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      examMode: json['exam_mode'],
      videoId: json['video_id'],
      durationMinutes: json['duration_minutes'],
      courseName: json['course_name'],
      questions: (json['questions'] as List)
          .map((e) => Question.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'exam_mode': examMode,
    'video_id': videoId,
    'duration_minutes': durationMinutes,
    'course_name': courseName,
    'questions': questions.map((e) => e.toJson()).toList(),
  };
}

class Question {
  final int id;
  final String questionText;
  final String questionType;
  final int mark;
  final int examId;
  final List<Option> options;

  Question({
    required this.id,
    required this.questionText,
    required this.questionType,
    required this.mark,
    required this.examId,
    required this.options,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      questionText: json['question_text'],
      questionType: json['question_type'],
      mark: json['mark'],
      examId: json['exam_id'],
      options: (json['options'] as List)
          .map((e) => Option.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'question_text': questionText,
    'question_type': questionType,
    'mark': mark,
    'exam_id': examId,
    'options': options.map((e) => e.toJson()).toList(),
  };
}

class Option {
  final int id;
  final int questionId;
  final String optionText;
  final int isCorrect;

  Option({
    required this.id,
    required this.questionId,
    required this.optionText,
    required this.isCorrect,
  });

  factory Option.fromJson(Map<String, dynamic> json) {
    return Option(
      id: json['id'],
      questionId: json['question_id'],
      optionText: json['option_text'],
      isCorrect: json['is_correct'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'question_id': questionId,
    'option_text': optionText,
    'is_correct': isCorrect,
  };
}

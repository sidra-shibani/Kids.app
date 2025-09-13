class AnswerModelResponse {
  final String questionid;
  final String selectedid;

  AnswerModelResponse({required this.questionid, required this.selectedid});

  Map<String, dynamic> toJson() {
    final data = {'question_id': questionid, 'selected_option_id': selectedid};
    return data;
  }

  factory AnswerModelResponse.fromJson(Map<String, dynamic> json) {
    return AnswerModelResponse(
      questionid: json['question_id'],
      selectedid: json['selected_option_id'] ?? '',
    );
  }

  @override
  String toString() {
    return 'AnswerModelResponse(questionid: $questionid, selectedid: $selectedid)';
  }
}

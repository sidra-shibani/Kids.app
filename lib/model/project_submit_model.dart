import 'package:dio/dio.dart';

class ProjectSubmitRequestBody {
  final String questionId;
  final String filePath;

  ProjectSubmitRequestBody({required this.questionId, required this.filePath});

  Future<FormData> toFormData() async {
    return FormData.fromMap({
      'question_id': questionId,
      'file_path': await MultipartFile.fromFile(filePath),
    });
  }

  @override
  String toString() {
    return 'ProjectSubmitRequestBody(questionId: $questionId, filePath: $filePath)';
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/controller/exam_server.dart';
import 'package:kids_app/cubit/exam_state.dart';

import 'package:kids_app/model/exam_result_model.dart';

class ExamResultCubit extends Cubit<ExamState<ExamResultResponse>> {
  final ExamServer examServer;

  ExamResultCubit(this.examServer) : super(ExamLoading<ExamResultResponse>());

  Future<void> fetchExamResult(int examId) async {
    emit(ExamLoading());

    final response = await examServer.getExamResult(examId);
    print(response);
    response.fold((error) {
      emit(ExamError(error.message));
    }, (data) => emit(ExamLoaded(data)));
  }
}

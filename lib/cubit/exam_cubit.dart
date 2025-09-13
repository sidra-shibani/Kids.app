import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/controller/exam_server.dart';
import 'package:kids_app/cubit/exam_state.dart';

import 'package:kids_app/model/exam_model.dart';

class ExamCubit extends Cubit<ExamState<ExamResponse>> {
  final ExamServer examServer;

  ExamCubit(this.examServer) : super(ExamLoading<ExamResponse>());

  Future<void> fetchExam(int courseId) async {
    emit(ExamLoading());

    final response = await examServer.getExam(courseId);
    print(response);
    response.fold((error) {
      emit(ExamError(error.message));
    }, (data) => emit(ExamLoaded(data)));
  }
}

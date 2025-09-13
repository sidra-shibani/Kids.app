import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/controller/exam_server.dart';
import 'package:kids_app/cubit/exam_state.dart';
import 'package:kids_app/model/answer_model.dart';

class AnswerCubit extends Cubit<ExamState> {
  final ExamServer examServer;

  AnswerCubit(this.examServer) : super(ExamInitial());

  Future<void> submitAnswers(List<AnswerModelResponse> answers) async {
    emit(ExamLoading());

    try {
      for (var answer in answers) {
        final result = await examServer.answer(answer);

        result.fold(
          (error) => emit(ExamError(error.message)),
          (response) => emit(ExamLoaded(response)),
        );
      }
    } catch (e) {
      emit(ExamError('An unexpected error occurred.'));
    }
  }
}

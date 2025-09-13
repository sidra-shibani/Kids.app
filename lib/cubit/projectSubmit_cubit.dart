import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/controller/exam_server.dart';
import 'package:kids_app/cubit/exam_state.dart';
import 'package:kids_app/model/project_submit_model.dart';

class ProjectSubmitCubit extends Cubit<ExamState> {
  final ExamServer examServer;

  ProjectSubmitCubit(this.examServer) : super(ExamInitial());

  Future<void> submitProject(String questionId, String filePath) async {
    emit(ExamLoading());

    try {
      final request = ProjectSubmitRequestBody(
        questionId: questionId,
        filePath: filePath,
      );

      final result = await examServer.projectSubmit(request);

      result.fold(
        (error) => emit(ExamError(error.message)),
        (message) => emit(ExamLoaded(message)),
      );
    } catch (e) {
      emit(ExamError('Unexpected error during submission.'));
    }
  }
}

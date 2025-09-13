import 'package:bloc/bloc.dart';
import 'package:kids_app/controller/courser_web_servers.dart';
import 'package:kids_app/cubit/courses_cubit.dart';
import 'package:kids_app/model/Mycourses_model.dart';
import 'package:kids_app/model/courses.dart';
import 'package:kids_app/model/videos_model.dart';
import 'package:meta/meta.dart';

class VideoCubit extends Cubit<CoursesState<VideoResponse>> {
  final CoursesService coursesService;

  VideoCubit(this.coursesService) : super(CourseLoading<VideoResponse>());

  Future<void> fetchVideos(int courseId) async {
    emit(CourseLoading());

    final response = await coursesService.getVideos(courseId);
    print(response);
    response.fold((error) {
      emit(CoursesError(error.message));
    }, (data) => emit(CoursesLoaded(data)));
  }
}

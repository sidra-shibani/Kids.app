import 'package:bloc/bloc.dart';
import 'package:kids_app/controller/courser_web_servers.dart';
import 'package:kids_app/cubit/courses_cubit.dart';
import 'package:kids_app/model/Mycourses_model.dart';
import 'package:kids_app/model/courses.dart';
import 'package:meta/meta.dart';

class MyCoursesCubit extends Cubit<CoursesState<MyCoursesResponse>> {
  final CoursesService coursesService;

  MyCoursesCubit(this.coursesService)
    : super(CourseLoading<MyCoursesResponse>());

  Future<void> fetchMycourses() async {
    emit(CourseLoading());

    final response = await coursesService.getMyCourses();
    print(response);
    response.fold((error) {
      emit(CoursesError(error.message));
    }, (data) => emit(CoursesLoaded(data)));
  }
}

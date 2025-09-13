// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:kids_app/controller/courser_web_servers.dart';
import 'package:kids_app/model/courses.dart';
import 'package:meta/meta.dart';

part 'courses_state.dart';

class CoursesCubit extends Cubit<CoursesState<CourseResponse>> {
  final CoursesService coursesService;

  CoursesCubit(this.coursesService) : super(CourseLoading<CourseResponse>());

  Future<void> fetchcourses() async {
    emit(CourseLoading());

    final response = await coursesService.getAllCourses();
    print(response);
    response.fold((error) {
      emit(CoursesError(error.message));
    }, (data) => emit(CoursesLoaded(data)));
  }
}

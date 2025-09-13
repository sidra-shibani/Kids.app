part of 'courses_cubit.dart';

abstract class CoursesState<T> {}

class CourseLoading<T> extends CoursesState<T> {}

class CoursesLoaded<T> extends CoursesState<T> {
  final T courses;

  CoursesLoaded(this.courses);
}

class CoursesError<T> extends CoursesState<T> {
  final String message;

  CoursesError(this.message);
}

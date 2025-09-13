abstract class ExamState<T> {}

class ExamInitial<T> extends ExamState<T> {}

class ExamLoading<T> extends ExamState<T> {}

class ExamLoaded<T> extends ExamState<T> {
  final T exam;

  ExamLoaded(this.exam);
}

class ExamError<T> extends ExamState<T> {
  final String message;

  ExamError(this.message);
}

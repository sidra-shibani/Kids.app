abstract class EnrollState<T> {}

class EnrollIdle<T> extends EnrollState<T> {}

class EnrollLoading<T> extends EnrollState<T> {}

class EnrollLoaded<T> extends EnrollState<T> {
  final T data;

  EnrollLoaded(this.data);
}

class EnrollError<T> extends EnrollState<T> {
  final String message;

  EnrollError(this.message);
}

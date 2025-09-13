part of 'username_cubit.dart';

abstract class UserState<T> {}

class UserLoading<T> extends UserState<T> {}

class UserLoaded<T> extends UserState<T> {
  final T user;

  UserLoaded(this.user);
}

class UserError<T> extends UserState<T> {
  final String message;

  UserError(this.message);
}

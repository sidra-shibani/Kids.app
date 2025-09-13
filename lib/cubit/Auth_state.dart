import 'package:kids_app/model/login_model.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthLoaded extends AuthState {
  final UserResponse token;

  AuthLoaded(this.token);
}

class AuthError extends AuthState {
  final String message;

  AuthError(this.message);
}

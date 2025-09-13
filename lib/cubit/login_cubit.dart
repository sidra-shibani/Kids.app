import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:kids_app/controller/api_service.dart';
import 'package:kids_app/cubit/Auth_state.dart';
import 'package:kids_app/helpers/core/SharedPreferencesHelper.dart';

class LoginCubit extends Cubit<AuthState> {
  final AuthService authService;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  LoginCubit(this.authService) : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());

    try {
      final result = await authService.login(email, password);

      result.fold(
        (error) {
          emit(AuthError(error.message));
        },
        (token) async {
          emit(AuthLoaded(token));
        },
      );
    } catch (e) {
      // Handle any unexpected errors
      emit(AuthError('An unexpected error occurred.'));
    }
  }
}

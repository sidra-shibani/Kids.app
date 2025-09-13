import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:kids_app/controller/api_service.dart';
import 'package:kids_app/cubit/Auth_state.dart';
import 'package:kids_app/helpers/core/SharedPreferencesHelper.dart';
import 'package:kids_app/model/register_model.dart';

class SignUpCubit extends Cubit<AuthState> {
  final AuthService authService;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController passwordConController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  SignUpCubit(this.authService) : super(AuthInitial());

  Future<void> register(RegisterRequestModel registerData) async {
    emit(AuthLoading());

    try {
      final result = await authService.SignUp(registerData);

      result.fold(
        (error) {
          emit(AuthError(error.message));
        },
        (token) async {
          emit(AuthLoaded(token));
        },
      );
    } catch (e) {
      emit(AuthError('An unexpected error occurred.'));
    }
  }
}

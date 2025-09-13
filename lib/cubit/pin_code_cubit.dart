import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:kids_app/controller/CourseEnrollment_service.dart';
import 'package:kids_app/cubit/Enroll_state.dart';

import 'package:kids_app/model/pin_code_model.dart';
import 'package:kids_app/model/pin_code_request_body.dart';

class PinCodeCubit extends Cubit<EnrollState<PinCodeModelResponse>> {
  final CourseEnrollmentService courseEnrollmentService;

  TextEditingController pinController = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  PinCodeCubit(this.courseEnrollmentService)
    : super(EnrollLoading<PinCodeModelResponse>());

  Future<void> pinCode(PinCodeModelResponse pindata) async {
    emit(EnrollLoading());

    try {
      final result = await courseEnrollmentService.pinCode(
        PinCodeRequestBody(pinCode: pinController.text),
      );

      result.fold(
        (error) {
          emit(EnrollError(error.message));
        },
        (response) {
          emit(EnrollLoaded(response));
        },
        // },
      );
    } catch (e) {
      emit(EnrollError('An unexpected error occurred.'));
    }
  }
}

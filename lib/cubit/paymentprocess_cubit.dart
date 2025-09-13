import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/controller/CourseEnrollment_service.dart';
import 'package:kids_app/cubit/Enroll_state.dart';
import 'package:kids_app/model/payment_process_model.dart';
import 'package:kids_app/model/paymentwithstripe_model.dart';

class PaymentprocessCubit extends Cubit<EnrollState<PaymentResponse>> {
  final CourseEnrollmentService courseEnrollmentService;

  TextEditingController promocodeController = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  PaymentprocessCubit(this.courseEnrollmentService) : super(EnrollIdle());

  Future<void> payment(PaymentRequest pindata) async {
    emit(EnrollLoading());

    try {
      final result = await courseEnrollmentService.payprocess(pindata);

      result.fold((error) {
        emit(EnrollError(error.message));
      }, (response) => emit(EnrollLoaded<PaymentResponse>(response)));
    } catch (e) {
      emit(EnrollError('An unexpected error occurred.'));
    }
  }
}

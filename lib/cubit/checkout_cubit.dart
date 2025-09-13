import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/controller/CourseEnrollment_service.dart';
import 'package:kids_app/cubit/Enroll_state.dart';
import 'package:kids_app/model/CourseEnrollment_model.dart';
import 'package:kids_app/model/StripeCheckout_model.dart';

class CheckoutCubit extends Cubit<EnrollState<CourseEnrollmentResponse>> {
  final CourseEnrollmentService courseEnrollmentService;

  CheckoutCubit(this.courseEnrollmentService)
    : super(EnrollLoading<CourseEnrollmentResponse>());

  Future<void> fetchCheckout(int courseId) async {
    emit(EnrollLoading());

    final response = await courseEnrollmentService.getCheckout(courseId);
    print(response);

    response.fold(
      (error) => emit(EnrollError(error.message)),
      (data) => emit(EnrollLoaded(data)),
    );
  }
}

class StripeCubit extends Cubit<EnrollState<StripeCheckoutResponse>> {
  final CourseEnrollmentService courseEnrollmentService;

  StripeCubit(this.courseEnrollmentService)
    : super(EnrollLoading<StripeCheckoutResponse>());

  Future<void> StripeCheckout(int courseId) async {
    emit(EnrollLoading());

    final response = await courseEnrollmentService.launchStripeCheckout(
      courseId,
    );
    print(response);

    response.fold(
      (error) => emit(EnrollError(error.message)),
      (data) => emit(EnrollLoaded(data)),
    );
  }
}

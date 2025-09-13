import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/const/colors.dart';
import 'package:kids_app/controller/CourseEnrollment_service.dart';
import 'package:kids_app/cubit/Enroll_state.dart';
import 'package:kids_app/cubit/checkout_cubit.dart';
import 'package:kids_app/cubit/pin_code_cubit.dart';
import 'package:kids_app/model/courses.dart';
import 'package:kids_app/model/pin_code_model.dart';
import 'package:kids_app/widgets/CheckoutBottomSheet.dart';

class CourseDetailBottomSheet extends StatelessWidget {
  final Course course;

  const CourseDetailBottomSheet({Key? key, required this.course})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    height: 5,
                    width: 40,
                    margin: EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                Text(
                  course.courseName,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 20),
                    SizedBox(width: 5),
                    Text("${course.rating}", style: TextStyle(fontSize: 16)),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  "Description",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                Text(course.description),
                SizedBox(height: 12),
                Text("Status: ${course.status}"),
                Text("Start Date: ${course.startDate.toLocal()}"),
                Text("End Date: ${course.endDate.toLocal()}"),
                Text("Price: \$${course.price}"),
                SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      _showPinCodeDialog(context, course.id);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: darkBlue,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text(
                      "Enroll",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showPinCodeDialog(BuildContext context, int courseId) {
    showDialog(
      context: context,
      builder: (context) {
        return BlocProvider(
          create: (context) =>
              PinCodeCubit(context.read<CourseEnrollmentService>()),
          child: BlocListener<PinCodeCubit, EnrollState<PinCodeModelResponse>>(
            listener: (context, state) {
              if (state is EnrollLoaded<PinCodeModelResponse>) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        CourseEnrollmentDetailsScreen(courseId: course.id),
                  ),
                );
              } else if (state is EnrollError<PinCodeModelResponse>) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            child: AlertDialog(
              title: Text("Enter PIN Code"),
              content: Builder(
                builder: (formContext) {
                  final pincodeCubit = formContext.read<PinCodeCubit>();
                  return Form(
                    key: pincodeCubit.formkey,
                    child: TextFormField(
                      controller: pincodeCubit.pinController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Pin code is required';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: 'Please enter your PIN code',
                        hintStyle: TextStyle(fontSize: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  );
                },
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text("Cancel"),
                ),
                BlocBuilder<PinCodeCubit, EnrollState<PinCodeModelResponse>>(
                  builder: (context, state) {
                    return ElevatedButton(
                      onPressed: () {
                        final cubit = context.read<PinCodeCubit>();
                        final formState = cubit.formkey.currentState;

                        if (formState != null && formState.validate()) {
                          final pin = cubit.pinController.text.trim();
                          if (pin.isNotEmpty) {
                            final pinData = PinCodeModelResponse(pinCode: pin);
                            cubit.pinCode(pinData);
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('PIN code is required'),
                            ),
                          );
                        }
                      },
                      child: Text("OK"),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

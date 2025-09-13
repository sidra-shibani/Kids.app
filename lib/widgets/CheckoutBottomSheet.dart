import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/controller/CourseEnrollment_service.dart';
import 'package:kids_app/cubit/checkout_cubit.dart';
import 'package:kids_app/cubit/Enroll_state.dart';
import 'package:kids_app/cubit/paymentprocess_cubit.dart';
import 'package:kids_app/model/CourseEnrollment_model.dart';
import 'package:kids_app/const/colors.dart';
import 'package:kids_app/model/payment_process_model.dart';
import 'package:kids_app/model/paymentwithstripe_model.dart';
import 'package:kids_app/view/payment_stripe.dart';

class CourseEnrollmentDetailsScreen extends StatelessWidget {
  final int courseId;

  const CourseEnrollmentDetailsScreen({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBlue,

      body: BlocProvider(
        create: (_) =>
            CheckoutCubit(context.read<CourseEnrollmentService>())
              ..fetchCheckout(courseId),
        child: BlocListener<PaymentprocessCubit, EnrollState<PaymentResponse>>(
          listener: (context, state) {
            if (state is EnrollError<PaymentProcessModelResponse>) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Error: ${state}')));
            } else if (state is EnrollLoaded<PaymentProcessModelResponse>) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Payment Successful!')));
            }
          },
          child:
              BlocBuilder<CheckoutCubit, EnrollState<CourseEnrollmentResponse>>(
                builder: (context, state) {
                  if (state is EnrollLoading<CourseEnrollmentResponse>) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is EnrollError<CourseEnrollmentResponse>) {
                    return Center(
                      child: Text(
                        'Error: ${state.message}',
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }

                  if (state is EnrollLoaded<CourseEnrollmentResponse>) {
                    final enrollment = state.data.data;

                    if (enrollment == null) {
                      return const Center(child: Text("No data found."));
                    }

                    final course = enrollment.course;
                    final user = enrollment.user;
                    final wallet = enrollment.wallet;

                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [CheckoutBottomSheet(response: state.data)],
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
        ),
      ),
    );
  }
}

class CheckoutBottomSheet extends StatefulWidget {
  final CourseEnrollmentResponse response;

  const CheckoutBottomSheet({Key? key, required this.response})
    : super(key: key);

  @override
  State<CheckoutBottomSheet> createState() => _CheckoutContentState();
}

class _CheckoutContentState extends State<CheckoutBottomSheet> {
  String? promoCode;
  void payWithWallet() {
    final walletBalance = widget.response.data!.wallet.balance;
    final coursePrice = widget.response.data!.course.price;

    if (walletBalance >= coursePrice) {
      final model = PaymentRequest(
        promoCode: promoCode ?? '',
        paymentMethod: 'wallet',
        courseId: widget.response.data!.course.id,
      );

      context.read<PaymentprocessCubit>().payment(model);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Insufficient wallet balance.')));
    }
  }

  void payRegularly() {
    final courseName = widget.response.data!.course.courseName;

    final model = PaymentRequest(
      promoCode: promoCode ?? '',
      paymentMethod: 'stripe',
      courseId: widget.response.data!.course.id,
    );

    context.read<PaymentprocessCubit>().payment(model);
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.response.data;
    if (data == null) {
      return const Center(child: Text("No checkout data available."));
    }

    final course = data.course;
    final user = data.user;
    final wallet = data.wallet;

    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Checkout",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Divider(),
          ListTile(
            title: const Text("Course"),
            subtitle: Text(course.courseName),
          ),
          ListTile(title: const Text("User"), subtitle: Text(user.username)),
          ListTile(
            title: const Text("Wallet Balance"),
            subtitle: Text("\$${wallet.balance.toStringAsFixed(2)}"),
          ),
          ListTile(
            title: const Text("Course Price"),
            trailing: Text("\$${course.price.toStringAsFixed(2)}"),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),

            child: Builder(
              builder: (context) {
                final promocubit = context.read<PaymentprocessCubit>();
                return Form(
                  key: promocubit.formkey,
                  child: TextFormField(
                    controller: context
                        .read<PaymentprocessCubit>()
                        .promocodeController,
                    decoration: InputDecoration(
                      labelText: 'Promo Code (Optional)',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value != null &&
                          value.isNotEmpty &&
                          value.length < 5) {
                        return 'Promo code must be at least 5 characters';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      promoCode = value;
                    },
                  ),
                );
              },
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: payWithWallet,
              style: ElevatedButton.styleFrom(
                backgroundColor: darkBlue,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: Text(
                "Pay with Wallet",

                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 10),
          BlocConsumer<PaymentprocessCubit, EnrollState>(
            listener: (context, state) {
              if (state is EnrollLoaded<PaymentResponse>) {
                final url = state.data.data.checkoutUrl;

                debugPrint('Navigating to Stripe WebView: $url');

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => WebViewCheckoutPage(checkoutUrl: url),
                  ),
                );
              } else if (state is EnrollError) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (context, state) {
              return SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: payRegularly,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: darkBlue,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    "Pay Regularly",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

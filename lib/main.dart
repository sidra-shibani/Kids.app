import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/controller/CourseEnrollment_service.dart';
import 'package:kids_app/controller/api_service.dart';
import 'package:kids_app/controller/courser_web_servers.dart';
import 'package:kids_app/controller/exam_server.dart';
import 'package:kids_app/controller/user_service.dart';
import 'package:kids_app/cubit/checkout_cubit.dart';
import 'package:kids_app/cubit/login_cubit.dart';
import 'package:kids_app/cubit/myCourses_cubit.dart';
import 'package:kids_app/cubit/paymentprocess_cubit.dart';
import 'package:kids_app/cubit/profile_cubit.dart';
import 'package:kids_app/cubit/projectSubmit_cubit.dart';
import 'package:kids_app/cubit/username_cubit.dart';

import 'package:kids_app/cubit/courses_cubit.dart';
import 'package:kids_app/view/login_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final CoursesService _coursesService = CoursesService();
  final UserService _userService = UserService();
  final AuthService _authService = AuthService();
  final ExamServer examservice = ExamServer();
  final CourseEnrollmentService courseEnrollmentService =
      CourseEnrollmentService();
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CoursesService>.value(value: _coursesService),
        RepositoryProvider<UserService>.value(value: _userService),
        RepositoryProvider<AuthService>.value(value: _authService),
        RepositoryProvider<CourseEnrollmentService>.value(
          value: courseEnrollmentService,
        ),
        RepositoryProvider<ExamServer>.value(value: examservice),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<CoursesCubit>(
            create: (context) =>
                CoursesCubit(context.read<CoursesService>())..fetchcourses(),
          ),
          BlocProvider<MyCoursesCubit>(
            create: (context) =>
                MyCoursesCubit(context.read<CoursesService>())
                  ..fetchMycourses(),
          ),
          BlocProvider<UsernameCubit>(
            create: (context) =>
                UsernameCubit(context.read<UserService>())..fetchusername(),
          ),
          BlocProvider<ProfileCubit>(
            create: (context) =>
                ProfileCubit(context.read<UserService>())..fetchprofile(),
          ),
          BlocProvider<categoryCubit>(
            create: (context) =>
                categoryCubit(context.read<UserService>())..fetchCategory(),
          ),
          BlocProvider<LoginCubit>(
            create: (context) => LoginCubit(context.read<AuthService>()),
          ),
          BlocProvider<CheckoutCubit>(
            create: (context) => CheckoutCubit(CourseEnrollmentService()),
          ),
          BlocProvider<PaymentprocessCubit>(
            create: (context) => PaymentprocessCubit(CourseEnrollmentService()),
          ),
          BlocProvider<ProjectSubmitCubit>(
            create: (context) => ProjectSubmitCubit(ExamServer()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Kids App',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          home: const LoginScreen(),
        ),
      ),
    );
  }
}

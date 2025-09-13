import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/controller/api_service.dart';
import 'package:kids_app/cubit/Auth_state.dart';
import 'package:kids_app/cubit/login_cubit.dart';
import 'package:kids_app/view/HomePageforguest.dart';

import 'package:kids_app/view/signup_screen.dart';
import 'package:kids_app/view/homepage_screen.dart';

import 'package:kids_app/helpers/core/SharedPreferencesHelper.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(context.read<AuthService>()),
      child: BlocListener<LoginCubit, AuthState>(
        listener: (context, state) async {
          if (state is AuthLoaded) {
            final token = state.token.data.isNotEmpty
                ? state.token.data[0].token
                : null;

            if (token != null) {
              await SharedPreferencesHelper.saveToken(token);

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => HomePageScreen()),
              );
            } else {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Token not found!')));
            }
          } else if (state is AuthError) {
            // Show error message
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Builder(
                builder: (formContext) {
                  final loginCubit = formContext.read<LoginCubit>();
                  return Form(
                    key: loginCubit.formkey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => SignUpScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                'SignUp',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'circe',
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => HomePageForGuestScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                'Skip',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'circe',
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        Container(
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height * 0.5,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/boy1.jpg'),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(width: 30),
                            const Text('LogIn', style: TextStyle(fontSize: 30)),
                          ],
                        ),

                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              TextFormField(
                                controller: loginCubit.emailController,

                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Email is required';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: 'Please enter your email!',
                                  hintStyle: TextStyle(fontSize: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 10),
                              TextFormField(
                                controller: loginCubit.passwordController,

                                obscureText: true,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Password is required';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: 'Please enter your password!',
                                  hintStyle: TextStyle(fontSize: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Column(
                          children: [
                            BlocBuilder<LoginCubit, AuthState>(
                              builder: (context, state) {
                                if (state is AuthLoading) {
                                  return ElevatedButton(
                                    onPressed: null,
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      backgroundColor: Colors.yellow,
                                    ),
                                    child: const SizedBox(
                                      height: 24,
                                      width: 24,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    ),
                                  );
                                } else {
                                  return ElevatedButton(
                                    onPressed: () {
                                      final cubit = context.read<LoginCubit>();
                                      final formState =
                                          cubit.formkey.currentState;

                                      if (formState != null &&
                                          formState.validate()) {
                                        final email = cubit.emailController.text
                                            .trim();
                                        final password = cubit
                                            .passwordController
                                            .text
                                            .trim();

                                        print("Email: $email");
                                        print("Password: $password");

                                        if (email.isNotEmpty &&
                                            password.isNotEmpty) {
                                          cubit.login(email, password);
                                        } else {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                'Email and Password cannot be empty',
                                              ),
                                            ),
                                          );
                                        }
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      backgroundColor: Colors.yellow,
                                    ),
                                    child: Text('LogIn'),
                                  );
                                }
                              },
                            ),
                            TextButton(
                              onPressed: () {
                                // Forgot Password Logic
                              },
                              child: Text(
                                'Forget password?',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primaryContainer,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

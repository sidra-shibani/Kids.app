import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/controller/api_service.dart';
import 'package:kids_app/cubit/Auth_state.dart';
import 'package:kids_app/cubit/signUp_cubit.dart';
import 'package:kids_app/model/register_model.dart';
import 'package:kids_app/view/login_screen.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(context.read<AuthService>()),
      child: BlocListener<SignUpCubit, AuthState>(
        listener: (context, state) async {
          if (state is AuthLoaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'SignUp successful! we send a verification email to you Check Your emai!',
                ),
              ),
            );

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => LoginScreen()),
            );
          } else if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Scaffold(
          backgroundColor: Color(0xffdbf0f1),
          body: Padding(
            padding: const EdgeInsets.all(0.0),
            child: Builder(
              builder: (formContext) {
                final signupCubit = formContext.read<SignUpCubit>();
                return Form(
                  key: signupCubit.formkey,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        Container(
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height * 0.3,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/rainbow.png'),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(width: 30),
                            const Text(
                              'Please fill the fields',
                              style: TextStyle(fontSize: 20),
                            ),
                          ],
                        ),

                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              TextFormField(
                                controller: signupCubit.nameController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'please enter your name!';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: 'please enter your  name!',
                                  hintStyle: TextStyle(fontSize: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),

                              TextFormField(
                                controller: signupCubit.emailController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'please enter the parent email!';
                                  }
                                  return null;
                                },
                                //obscureText: true,
                                decoration: InputDecoration(
                                  hintText: 'please enter the parent email!',
                                  hintStyle: TextStyle(fontSize: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              TextFormField(
                                controller: signupCubit.passwordController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'please enter your password!';
                                  }
                                  return null;
                                },

                                decoration: InputDecoration(
                                  hintText: 'please enter your password!',
                                  hintStyle: TextStyle(fontSize: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              TextFormField(
                                controller: signupCubit.passwordConController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'please enter your pass con!';
                                  }
                                  if (value !=
                                      signupCubit.passwordController.text) {
                                    return 'Passwords do not match!';
                                  }
                                  return null;
                                },
                                // obscureText: true,
                                decoration: InputDecoration(
                                  hintText: 'please enter your pass con !',
                                  hintStyle: TextStyle(fontSize: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                            ],
                          ),
                        ),

                        Column(
                          children: [
                            BlocBuilder<SignUpCubit, AuthState>(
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
                                      final cubit = context.read<SignUpCubit>();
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
                                        final name = cubit.nameController.text
                                            .trim();
                                        final passcon = cubit
                                            .passwordConController
                                            .text
                                            .trim();

                                        print("Email: $email");
                                        print("Password: $password");
                                        print("Name: $name");
                                        print(
                                          "Password Confirmation: $passcon",
                                        );

                                        if (email.isNotEmpty &&
                                            password.isNotEmpty &&
                                            passcon.isNotEmpty &&
                                            name.isNotEmpty) {
                                          final registerData =
                                              RegisterRequestModel(
                                                username: name,
                                                email: email,
                                                password: password,
                                                password_confirmation: passcon,
                                                userType: 'child',
                                              );

                                          cubit.register(registerData);
                                        } else {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                'Please fill all fields',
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
                                    child: Text('SignUp'),
                                  );
                                }
                              },
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => LoginScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                'Already have an account?',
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
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

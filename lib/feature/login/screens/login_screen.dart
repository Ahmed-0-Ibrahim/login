import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login/feature/home/home.dart';
import 'package:login/feature/login/cubit/cubit.dart';
import 'package:login/feature/login/cubit/states.dart';
import 'package:login/feature/signup/screens/signup_screen.dart';
import 'package:login/shared/component/component.dart';
import 'package:login/shared/enum/enum.dart';
import 'package:login/shared/style/colors.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginStates>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: LoginCubit.get(context).formLoginKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Login',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(
                          'login now to browse our hot offers',
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                        ),
                        const SizedBox(height: 30),
                        defaultFormField(
                          controller: LoginCubit.get(context).phoneController,
                          type: TextInputType.emailAddress,
                          validate: (value) {
                            if (value!.isEmpty) {
                              return 'pleas enter your phone';
                            }
                          },
                          label: 'phone',
                          prefixIcon: Icons.phone,
                        ),
                        const SizedBox(height: 20),
                        defaultFormField(
                          suffixIcon: Icon(
                            LoginCubit.get(context).isPassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          suffixFunction: () {
                            LoginCubit.get(context).changeVisiabilty();
                          },
                          onSubmit: (v) {
                            // if (formLoginKey.currentState!.validate()) {
                            //   LoginCubit.get(context).userLogin(
                            //       email: emailController.text,
                            //       password: passwordController.text);
                            // }
                          },
                          isPassword: LoginCubit.get(context).isPassword,
                          controller:
                              LoginCubit.get(context).passwordController,
                          type: TextInputType.visiblePassword,
                          validate: (value) {
                            if (value!.isEmpty) {
                              return 'pleas enter your password';
                            }
                          },
                          label: 'Password',
                          prefixIcon: Icons.lock,
                        ),
                        const SizedBox(height: 30),
                        state is LoadingState
                            ? Center(
                              child: CircularProgressIndicator(
                                color: primaryColor,
                              ),
                            )
                            : defaultButton(
                              function: () {
                                if (LoginCubit.get(
                                  context,
                                ).formLoginKey.currentState!.validate()) {
                                  LoginCubit.get(context).login();
                                }
                              },
                              text: 'Login',
                              // isUpperCase: false,
                            ),
                        // ConditionalBuilder(
                        //   condition: state is! LoginLoadingState,
                        //   builder: (context) => defaultButton(
                        //       function: () {
                        //         if (formLoginKey.currentState!.validate()) {
                        //           LoginCubit.get(context).userLogin(
                        //               email: emailController.text,
                        //               password: passwordController.text);
                        //         }
                        //       },
                        //       text: 'Login',
                        //       isUpperCase: true),
                        //   fallback: (context) =>
                        //       const Center(child: CircularProgressIndicator()),
                        // ),
                        Row(
                          children: [
                            const Text('Don\'t have an account?'),
                            defaultTextButton(
                              function: () {
                                navigateTo(
                                  context,
                                  SignupScreen(),
                                  replace: true,
                                );
                              },
                              text: 'signup',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
        listener: (context, state) {
          if (state is SuccessState) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => Home(loginModel: state.loginModel),
              ),
            );
          }
        },
      ),
    );
  }
}

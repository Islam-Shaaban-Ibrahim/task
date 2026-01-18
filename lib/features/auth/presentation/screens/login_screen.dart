import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/utils/router/app_router.dart';
import 'package:task/core/utils/helper_methods.dart';
import 'package:task/core/utils/validator.dart';
import 'package:task/core/presentation/widgets/custom_button.dart';
import 'package:task/core/presentation/widgets/default_text_form_field.dart';
import 'package:task/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:task/features/auth/presentation/cubit/auth_states.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.email});
  final String? email;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    emailController = TextEditingController(
      text: widget.email != null ? widget.email! : '',
    );
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    return BlocListener<AuthCubit, AuthStates>(
      listenWhen: (previous, current) => current.isAuth,
      listener: (_, state) {
        if (state is AuthSuccess) {
          showSnackBar('Login successful', context);
          if (state.user.isVerified) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.home,
              (route) => false,
              arguments: state.user,
            );
          } else {
            Navigator.pushNamed(
              context,
              AppRoutes.verifyEmail,
              arguments: state.user,
            );
          }
        }
        if (state is AuthError) {
          showSnackBar(state.message, context);
        }
      },
      child: Scaffold(
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 15,
                children: [
                  const SizedBox(height: 30),
                  Text('Welcome to RoleMate', style: style.titleLarge),
                  const SizedBox(height: 10),

                  Text('Email', style: style.titleMedium),
                  DefaultTextFormField(
                    hintText: 'Enter your email',
                    validator: Validator.isValidEmail,
                    controller: emailController,
                  ),
                  Text('Password', style: style.titleMedium),
                  DefaultTextFormField(
                    isPassword: true,
                    hintText: 'Enter your password',
                    validator: Validator.isValidPassword,
                    controller: passwordController,
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.forgotPassword);
                    },
                    child: Text('Forgot password?', style: style.titleMedium),
                  ),

                  const SizedBox(height: 10),
                  Center(
                    child: BlocBuilder<AuthCubit, AuthStates>(
                      buildWhen: (previous, current) => current.isAuth,
                      builder: (context, state) {
                        return CustomButton(
                          title: 'Login',
                          isLoading: state is AuthLoading,
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              context.read<AuthCubit>().login(
                                email: emailController.text,
                                password: passwordController.text,
                              );
                            }
                          },
                        );
                      },
                    ),
                  ),

                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<AuthCubit>().socialLogin();
                      },
                      child: Text('Google Login', style: style.titleMedium),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.register,
                        );
                      },
                      child: Text('create account?', style: style.titleMedium),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

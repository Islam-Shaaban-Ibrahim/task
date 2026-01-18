import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/utils/router/app_router.dart';
import 'package:task/core/utils/helper_methods.dart';
import 'package:task/core/utils/validator.dart';
import 'package:task/core/presentation/widgets/custom_button.dart';
import 'package:task/core/presentation/widgets/default_text_form_field.dart';
import 'package:task/features/auth/domain/use_cases/register_use_case.dart';
import 'package:task/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:task/features/auth/presentation/cubit/auth_states.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    return BlocListener<AuthCubit, AuthStates>(
      listenWhen: (previous, current) => current.isAuth,
      listener: (_, state) {
        if (state is AuthSuccess) {
          showSnackBar('Registration successful', context);
          Navigator.pushNamed(
            context,
            AppRoutes.verifyEmail,
            arguments: state.user,
          );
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
                  Text('Name', style: style.titleMedium),
                  DefaultTextFormField(
                    hintText: 'Enter your name',
                    validator: Validator.isValidName,
                    controller: nameController,
                  ),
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
                  Text('Confirm Password', style: style.titleMedium),
                  DefaultTextFormField(
                    isPassword: true,
                    hintText: 'confirm password',
                    validator: (value) {
                      return Validator.confirmPassword(
                        value,
                        passwordController.text,
                      );
                    },
                    controller: confirmPasswordController,
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: BlocBuilder<AuthCubit, AuthStates>(
                      buildWhen: (previous, current) => current.isAuth,
                      builder: (context, state) {
                        return CustomButton(
                          title: 'Create Account',
                          isLoading: state is AuthLoading,
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              final params = RegisterParams(
                                name: nameController.text,
                                email: emailController.text,
                                password: passwordController.text,
                                passwordConfirmation:
                                    confirmPasswordController.text,
                              );
                              context.read<AuthCubit>().register(params);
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
                      child: Text('Google SignUp', style: style.titleMedium),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.login,
                        );
                      },
                      child: Text(
                        'Already have an account?',
                        style: style.titleMedium,
                      ),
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

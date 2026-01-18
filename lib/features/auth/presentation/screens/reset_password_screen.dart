import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/utils/router/app_router.dart';
import 'package:task/core/utils/helper_methods.dart';
import 'package:task/core/utils/validator.dart';
import 'package:task/core/presentation/widgets/custom_button.dart';
import 'package:task/core/presentation/widgets/default_text_form_field.dart';
import 'package:task/features/auth/domain/use_cases/reset_password_use_case.dart';
import 'package:task/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:task/features/auth/presentation/cubit/auth_states.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key, required this.email});
  final String email;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  late final TextEditingController codeController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    codeController = TextEditingController();
    emailController = TextEditingController(text: widget.email);
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    codeController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    return BlocListener<AuthCubit, AuthStates>(
      listenWhen: (previous, current) => current.isResetPassword,
      listener: (ctx, state) {
        if (state is ResetPasswordSuccess) {
          showSnackBar('Reset password successful', context);
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.login,
            (route) => false,
            arguments: emailController.text,
          );
        }
        if (state is ResetPasswordError) {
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
                  const SizedBox(height: 60),

                  Text('Email', style: style.titleMedium),
                  DefaultTextFormField(
                    hintText: 'Enter your email',
                    validator: Validator.isValidEmail,
                    controller: emailController,
                  ),
                  Text('Code', style: style.titleMedium),
                  DefaultTextFormField(
                    hintText: 'Enter Code received by email',
                    validator: Validator.isValidField,
                    controller: codeController,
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
                      buildWhen: (previous, current) => current.isResetPassword,
                      builder: (context, state) {
                        return CustomButton(
                          title: 'Reset Password',
                          isLoading: state is ResetPasswordLoading,
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              final params = ResetPasswordParams(
                                token: codeController.text,
                                email: emailController.text,
                                password: passwordController.text,
                                passwordConfirmation:
                                    confirmPasswordController.text,
                              );
                              context.read<AuthCubit>().resetPassword(params);
                            }
                          },
                        );
                      },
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

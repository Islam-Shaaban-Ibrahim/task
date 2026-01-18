import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/utils/router/app_router.dart';
import 'package:task/core/utils/helper_methods.dart';
import 'package:task/core/utils/validator.dart';
import 'package:task/core/presentation/widgets/custom_button.dart';
import 'package:task/core/presentation/widgets/default_text_form_field.dart';
import 'package:task/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:task/features/auth/presentation/cubit/auth_states.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late final TextEditingController emailController;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    emailController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme;
    return BlocListener<AuthCubit, AuthStates>(
      listenWhen: (previous, current) => current.isForgotPassword,
      listener: (_, state) {
        if (state is ForgotPasswordSuccess) {
          showSnackBar('Code sent successfully', context);
          Navigator.pushNamed(
            context,
            AppRoutes.resetPassword,
            arguments: emailController.text,
          );
        }
        if (state is ForgotPasswordError) {
          showSnackBar(state.message, context);
        }
      },
      child: Scaffold(
        body: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 15,
              children: [
                Text('Email', style: style.titleMedium),
                DefaultTextFormField(
                  hintText: 'Enter your email',
                  validator: Validator.isValidEmail,
                  controller: emailController,
                ),

                const SizedBox(height: 10),
                Center(
                  child: BlocBuilder<AuthCubit, AuthStates>(
                    buildWhen: (previous, current) => current.isForgotPassword,
                    builder: (context, state) {
                      return CustomButton(
                        title: 'Send code',
                        isLoading: state is ForgotPasswordLoading,
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context.read<AuthCubit>().forgotPassword(
                              email: emailController.text,
                            );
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
    );
  }
}

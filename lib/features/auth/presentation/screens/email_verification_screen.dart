import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/utils/router/app_router.dart';
import 'package:task/core/utils/theming/app_colors.dart';
import 'package:task/core/utils/helper_methods.dart';
import 'package:task/core/presentation/widgets/custom_button.dart';
import 'package:task/core/domain/entities/user_entity.dart';
import 'package:task/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:task/features/auth/presentation/cubit/auth_states.dart';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key, required this.user});
  final UserEntity user;

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  static const int codeLength = 6;
  final List<TextEditingController> _controllers = List.generate(
    codeLength,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(
    codeLength,
    (_) => FocusNode(),
  );
  final List<String> _code = List.filled(codeLength, '');

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _onCodeChanged(String value, int index) {
    if (value.length == 1) {
      _code[index] = value;
      if (index < codeLength - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
        _submitCode();
      }
    } else if (value.isEmpty) {
      _code[index] = '';
    }

    setState(() {});
  }

  void _submitCode() {
    final fullCode = _code.join();
    if (fullCode.length == codeLength) {
      context.read<AuthCubit>().verifyEmail(
        email: widget.user.email,
        code: fullCode,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BlocListener<AuthCubit, AuthStates>(
          listenWhen: (previous, current) => current.isVerifyEmail,
          listener: (_, state) {
            if (state is VerifyEmailSuccess) {
              showSnackBar('Verification successful', context);
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.home,
                (route) => false,
                arguments: widget.user,
              );
            }

            if (state is VerifyEmailError) {
              showSnackBar(state.message, context);
            }
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.mark_email_read_outlined,
                size: 80,
                color: ColorsManager.primaryColor,
              ),
              const SizedBox(height: 20),
              const Text(
                'Enter Verification Code',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                'We sent a code to your email "${widget.user.email}"',
                style: TextStyle(fontSize: 16, color: ColorsManager.greyColor),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Text(
                'Note: this code is here for testing "${widget.user.verificationCode}"',
                style: TextStyle(fontSize: 16, color: ColorsManager.greyColor),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(codeLength, (index) {
                  return Container(
                    width: 50,
                    height: 60,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    child: TextField(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],

                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLength: 1,
                      decoration: InputDecoration(
                        counterText: '',
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: ColorsManager.greyColor,
                            width: 2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: ColorsManager.primaryColor,
                            width: 3,
                          ),
                        ),
                        filled: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[a-zA-Z0-9]'),
                        ),
                      ],
                      onChanged: (value) => _onCodeChanged(value, index),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 30),

              TextButton(
                onPressed: () {
                  showSnackBar('Code Resent', context);
                },
                child: const Text('Resend code'),
              ),

              const SizedBox(height: 30),
              BlocBuilder<AuthCubit, AuthStates>(
                buildWhen: (previous, current) => current.isVerifyEmail,
                builder: (context, state) {
                  return CustomButton(
                    isLoading: state is VerifyEmailLoading,
                    title: 'Verify',
                    onPressed: _submitCode,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

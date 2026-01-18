import 'package:flutter/material.dart';
import 'package:task/core/utils/theming/app_colors.dart';

class DefaultTextFormField extends StatefulWidget {
  const DefaultTextFormField({
    super.key,
    required this.hintText,
    required this.controller,
    this.validator,
    this.isPassword = false,

    this.suffix,
    this.maxLength,
  });
  final String hintText;
  final int? maxLength;

  final bool isPassword;
  final Widget? suffix;

  final TextEditingController controller;
  final String? Function(String?)? validator;

  @override
  State<DefaultTextFormField> createState() => _DefaultTextFormFieldState();
}

class _DefaultTextFormFieldState extends State<DefaultTextFormField> {
  bool isObscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLength: widget.maxLength,
      obscureText: widget.isPassword ? isObscure : false,
      validator: widget.validator,

      controller: widget.controller,
      decoration: InputDecoration(
        errorStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: ColorsManager.redColor,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: ColorsManager.greyColor,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: ColorsManager.greyColor,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: ColorsManager.primaryColor,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorsManager.redColor, width: 2),
          borderRadius: BorderRadius.circular(15),
        ),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () {
                  isObscure = !isObscure;
                  setState(() {});
                },
                icon: isObscure
                    ? const Icon(Icons.visibility_outlined)
                    : const Icon(Icons.visibility_off_outlined),
              )
            : null,
        hintText: widget.hintText,
        hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontSize: 18,
          color: ColorsManager.greyColor,
        ),
        filled: true,
        fillColor: ColorsManager.whiteColor,
      ),
    );
  }
}

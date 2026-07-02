import 'package:flutter/material.dart';
import 'package:whats_for_dinner/components/components.dart';
import 'package:whats_for_dinner/generated/assets.gen.dart';
import 'package:whats_for_dinner/utils/app_constant.dart';
import 'package:whats_for_dinner/utils/common_button.dart';

class EmailField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final String? Function(String? value)? validator;
  final TextInputAction? textInputAction;
  final String? labelText;

  const EmailField({
    super.key,
    required this.controller,
    this.hintText,
    this.validator,
    this.textInputAction,
    this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return AppInputField(
      hintText: hintText,

      keyboardType: TextInputType.emailAddress,
      controller: controller,
      validator: (value) {
        if(value == null || value.isEmpty) {
          return "Please enter your email address";
        }
        else if (!AppConstants.emailRegExp.hasMatch(value)){
          return "Please enter a valid email address";
        }
        return null;
      },
      textInputAction: TextInputAction.next,
      labelText: labelText ?? "Email Address",
    );
  }
}

class PasswordField extends StatelessWidget {
  final TextEditingController controller;
  final TextEditingController? matchController;
  final String? hintText;
  final bool isObscure;
  final Function() toggleObscure;
  final String? Function(String? value)? validator;
  final TextInputAction? textInputAction;
  final String? labelText;
  final ValueChanged<String>? onChanged;

  final String? matchErrorText;

  const PasswordField({
    super.key,
    required this.controller,
    this.matchController,
    this.hintText,
    required this.isObscure,
    required this.toggleObscure,
    this.validator,
    this.labelText,
    this.textInputAction,
    this.onChanged,
    this.matchErrorText,
  });

  @override
  Widget build(BuildContext context) {
    return AppInputField(
      hintText: hintText,
      controller: controller,
      obscureText: isObscure,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: textInputAction,
      labelText: labelText ?? "Password",
      onChanged: onChanged,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please enter your password";
        }

        if (!AppConstants.passwordRegExp.hasMatch(value)) {
          return "Password must have at least 8 characters, 1 uppercase letter, 1 number, and 1 special character";
        }

        if (matchController != null && value != matchController!.text) {
          return matchErrorText ?? "Passwords do not match";
        }

        if (validator != null) {
          return validator!(value);
        }

        return null;
      },
      suffixIcon: CommonButton.cupertino(
        onTap: toggleObscure,
        child: isObscure
            ? Assets.icons.auth.icHidePassword.svg()
            : Assets.icons.auth.icShowPassword.svg(),
      ),
    );
  }
}
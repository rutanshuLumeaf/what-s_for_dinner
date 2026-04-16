import 'package:flutter/material.dart';
import 'package:whats_for_dinner/components/components.dart';
import 'package:whats_for_dinner/generated/assets.gen.dart';
import 'package:whats_for_dinner/utils/app_constant.dart';
import 'package:whats_for_dinner/utils/common_button.dart';

class EmailField extends StatelessWidget {
  final TextEditingController passController;
  final String? hintText;
  final String? Function(String? value)? validator;
  final TextInputAction? textInputAction;
  final String? labelText;

  const EmailField({
    super.key,
    required this.passController,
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
      controller: passController,
      validator: (value) {
        if(value == null || value.isEmpty) {
          return "Please enter your email address";
        }
        else if (!AppConstants.emailRegExp.hasMatch(value)){
          return "Please enter a valid email address";
        }
        return null;
      },
      textInputAction: textInputAction,
      labelText: labelText,
    );
  }
}


class PasswordField extends StatelessWidget {
  final TextEditingController passController;
  final String? hintText;
  final bool isObscure;
  final Function() toggleObscure;
  final String? Function(String? value)? validator;
  final TextInputAction? textInputAction;
  final String? labelText;

  final ValueChanged<String>? onChanged;

  const PasswordField({
    super.key,
    required this.passController,
    this.hintText,
    required this.isObscure,
    required this.toggleObscure,
    this.validator,
    this.labelText,
    this.textInputAction,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppInputField(
      hintText: hintText,
      controller: passController,
      obscureText: isObscure,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: textInputAction,
      labelText: labelText,
      onChanged: onChanged,
      validator: (value) {
        if(value == null || value.isEmpty) {
          return "Please enter your password";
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

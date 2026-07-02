import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:whats_for_dinner/core/core.dart';
import 'package:whats_for_dinner/generated/assets.gen.dart';
import 'package:whats_for_dinner/resources/resources.dart';

class PasswordValidations extends StatefulWidget {
  final TextEditingController controller;

  const PasswordValidations({
    super.key,
    required this.controller,
  });

  @override
  State<PasswordValidations> createState() => _PasswordValidationsState();
}

class _PasswordValidationsState extends State<PasswordValidations> {
  final ValueNotifier<bool> length = ValueNotifier(false);
  final ValueNotifier<bool> hasUppercase = ValueNotifier(false);
  final ValueNotifier<bool> hasNumber = ValueNotifier(false);
  final ValueNotifier<bool> hasSpecialChar = ValueNotifier(false);

  @override
  void initState() {
    super.initState();

    widget.controller.addListener(() => _validate(widget.controller.text),);
    _validate(widget.controller.text);
  }

  void _validate(String text) {
    final text = widget.controller.text;

    length.value = text.length >= 8;
    hasUppercase.value = text.contains(RegExp(r'[A-Z]'));
    hasNumber.value = text.contains(RegExp(r'[0-9]'));

    hasSpecialChar.value =
        text.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-\\/]'));
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: Spacing.xSmall,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [


        _PasswordValidation(
              text: "At least 8 characters",
          valueNotifier: length,

        ),


        _PasswordValidation(
              text: "One uppercase letter",
          valueNotifier: hasUppercase,
        ),


        _PasswordValidation(
          text: "One number",
          valueNotifier: hasNumber,
        ),


        _PasswordValidation(
              text: "One special character",
          valueNotifier: hasSpecialChar,

        ),

      ],
    );
  }
}

class _PasswordValidation extends StatelessWidget {
  final String text;
  final ValueNotifier<bool> valueNotifier;
  const _PasswordValidation({
    required this.text,
    required this.valueNotifier,
  });

  @override
  Widget build(BuildContext context) {



    return ValueListenableBuilder(
      valueListenable: valueNotifier,
      builder: (context, value, child) {
        final color = value
            ? context.colorScheme.primary
            : context.colorScheme.surfaceTint;
        return Padding(
          padding: const EdgeInsets.only(bottom: Spacing.xSmall),
          child: Row(
            children: [
              switch(value) {
                true => Assets.icons.auth.icPassCheck.svg(),
                false => Assets.icons.auth.icPassWrong.svg(),
              },
              Gap(Spacing.small),
              Text(
                text,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:whats_for_dinner/components/components.dart';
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
  final ValueNotifier<int> length = ValueNotifier(0);
  final ValueNotifier<bool> hasUppercase = ValueNotifier(false);
  final ValueNotifier<bool> hasNumber = ValueNotifier(false);
  final ValueNotifier<bool> hasSpecialChar = ValueNotifier(false);

  @override
  void initState() {
    super.initState();

    widget.controller.addListener(_validate);
    _validate(); // initial run
  }

  void _validate() {
    final text = widget.controller.text;

    length.value = text.length;
    hasUppercase.value = text.contains(RegExp(r'[A-Z]'));
    hasNumber.value = text.contains(RegExp(r'[0-9]'));

    hasSpecialChar.value =
        text.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-\\/]'));
  }

  @override
  void dispose() {
    widget.controller.removeListener(_validate);

    length.dispose();
    hasUppercase.dispose();
    hasNumber.dispose();
    hasSpecialChar.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: Spacing.xSmall,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder<int>(
          valueListenable: length,
          builder: (context, value, _) {
            return _PasswordValidation(
              text: "At least 8 characters",
              isVerified: value >= 8,
            );
          },
        ),


        ValueListenableBuilder<bool>(
          valueListenable: hasUppercase,
          builder: (context, value, _) {
            return _PasswordValidation(
              text: "One uppercase letter",
              isVerified: value,
            );
          },
        ),


        ValueListenableBuilder<bool>(
          valueListenable: hasNumber,
          builder: (context, value, _) {
            return _PasswordValidation(
              text: "One number",
              isVerified: value,
            );
          },
        ),


        ValueListenableBuilder<bool>(
          valueListenable: hasSpecialChar,
          builder: (context, value, _) {
            return _PasswordValidation(
              text: "One special character",
              isVerified: value,
            );
          },
        ),
      ],
    );
  }
}

class _PasswordValidation extends StatelessWidget {
  final String text;
  final bool isVerified;

  const _PasswordValidation({
    required this.text,
    required this.isVerified,
  });

  @override
  Widget build(BuildContext context) {
    final color = isVerified
        ? context.colorScheme.primary
        : context.colorScheme.surfaceTint;

    final icon = isVerified
        ? Assets.icons.auth.icPassCheck.svg()
        : Assets.icons.auth.icPassWrong.svg();

    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.xSmall),
      child: Row(
        children: [
          icon,
          const Gap(Spacing.small),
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
  }
}


import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:whats_for_dinner/core/core.dart';
import 'package:whats_for_dinner/generated/assets.gen.dart';
import 'package:whats_for_dinner/resources/resources.dart';

class SignInWithGoogle extends StatelessWidget {
  const SignInWithGoogle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(vertical: Spacing.medium),
      width: context.width,
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: ShapeBorderRadius.xLarge,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.icons.auth.icLogoGoogle.svg(),
          Gap(Spacing.small),
          Text(
            "Continue with Google",
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          )
        ],

      ),
    );
  }
}


class SignInWithApple extends StatelessWidget {
  const SignInWithApple({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(vertical: Spacing.medium),
      width: context.width,
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: ShapeBorderRadius.xLarge,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.icons.auth.icLogoApple.svg(),
          Gap(Spacing.small),
          Text(
            "Continue with Apple",
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          )
        ],

      ),
    );
  }
}

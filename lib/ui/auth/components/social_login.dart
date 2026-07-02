
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:whats_for_dinner/core/core.dart';
import 'package:whats_for_dinner/generated/assets.gen.dart';
import 'package:whats_for_dinner/resources/resources.dart';
import 'package:whats_for_dinner/utils/common_button.dart';

enum SocialLoginType {
  google,
  apple,
}

class SocialLoginButtons extends StatelessWidget {
  final VoidCallback onGoogleSignIn;
  final VoidCallback onAppleSignIn;

  const SocialLoginButtons(
      {super.key, required this.onGoogleSignIn, required this.onAppleSignIn});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _OrContinueWith(),
        Gap(Spacing.xLarge),
        _SocialButton(socialLoginType: SocialLoginType.google, onTap: onGoogleSignIn,),
        if(Platform.isIOS)
          ...[
            Gap(Spacing.medium),
            _SocialButton(socialLoginType: SocialLoginType.apple, onTap: onAppleSignIn,),
          ]
      ],
    );
  }
}


class _SocialButton extends StatelessWidget {
  final SocialLoginType socialLoginType;
  final VoidCallback onTap;

  const _SocialButton({required this.socialLoginType, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Container(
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
            switch(socialLoginType){
              SocialLoginType.google => Assets.icons.auth.icLogoGoogle.svg(),
              SocialLoginType.apple => Assets.icons.auth.icLogoApple.svg(),
            },

            Gap(Spacing.small),

            Text(
              switch(socialLoginType){
                SocialLoginType.google => "Continue with Google",
                SocialLoginType.apple => "Continue with Apple",
              },
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            )
          ],

        ),
      ),
    );
  }
}


class _OrContinueWith extends StatelessWidget {
  const _OrContinueWith();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Spacing.medium,
          ),
          child: Text(
            "Or continue with",
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: context.colorScheme.surfaceTint,
            ),
          ),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}

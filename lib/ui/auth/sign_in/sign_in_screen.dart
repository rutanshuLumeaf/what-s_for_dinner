part of 'sign_in.dart';

class SignInScreen extends StatelessWidget {
  static const String routeName = '/sign_in';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<SignInProvider>(
      create: (context) => SignInProvider(context: context),
      child: const SignInScreen(),
    );
  }

  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SignInProvider>();

    final obscure = context.select<SignInProvider, bool>(
          (value) => value._isObscure,
    );

    return GradientScaffold(
      appBar: const GradientAppBar(title: "Sign In"),

      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Spacing.normal,
          vertical: Spacing.large,
        )+EdgeInsets.only(bottom: context.padding.bottom),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome Back",
              style: context.textTheme.headlineSmall?.copyWith(
                color: context.colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),

            const Gap(Spacing.xSmall),

            Text(
              "Sign in to continue planning your meals \neffortlessly.",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),

            const Gap(Spacing.xLarge),

            Text(
              "Email Address",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurface,
              ),
            ),

            const Gap(Spacing.small),

            const AppInputField(
              hintText: "Enter your email address",
            ),

            const Gap(Spacing.normal),

            Text(
              "Password",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurface,
              ),
            ),

            const Gap(Spacing.small),

            AppInputField(
              hintText: "Enter your password",
              obscureText: obscure,
              suffixIcon: CommonButton.cupertino(
                onTap: provider.toggleObscure,
                child: obscure
                    ? Assets.icons.signIn.icHidePassword.svg()
                    : Assets.icons.signIn.icShowPassword.svg(),
              ),
            ),

            const Gap(Spacing.medium),

            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                "Forgot Password?",
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),

            const Gap(28),

            PrimaryButton(
              width: context.width,
              onTap: () {},
              child: Text(
                "Sign In",
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const Gap(Spacing.xLarge),

            Row(
              children: [
                const Expanded(child: Divider()),

                Padding(
                  padding: const EdgeInsets.symmetric(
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
            ),
            Gap(Spacing.xLarge),
            SignInWithGoogle(),
            Gap(Spacing.medium),
            SignInWithApple(),
            Spacer(),
            Align(
              alignment: Alignment.center,
              child: RichText(
                textAlign: TextAlign.center,
                  text: TextSpan(
                    text: "Don’t have an account? ",
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: context.colorScheme.surfaceTint,
                    ),
                    children: [
                      TextSpan(
                        text: "Sign Up",
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: context.colorScheme.primary,
                          decoration: TextDecoration.underline,
                          decorationColor: context.colorScheme.primary,
                        ),
                      )
                    ]
                  )
              ),
            )
          ],
        ),
      ),
    );
  }
}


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
          Assets.icons.signIn.icLogoGoogle.svg(),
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
          Assets.icons.signIn.icLogoApple.svg(),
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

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
    return GradientScaffold(
      appBar: const GradientAppBar(title: "Sign In",showBack: false,),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.symmetric(
              horizontal: Spacing.normal,
              vertical: Spacing.large,
            ) +
            EdgeInsets.only(bottom: context.padding.bottom),
        child: _Body(),
      ),
      bottomNavigationBar: SafeArea(
          minimum: EdgeInsets.only(
              bottom: context.padding.bottom + Spacing.large),
          child: _DoNotHaveAccount()),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SignInProvider>();

    final isObscure = context.select<SignInProvider, bool>((value) =>
    value.isObscure);

    return Form(
      key: provider.formKey,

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

          EmailField(
            labelText: "Email Address",
            controller: provider.emailController,
            hintText: "Enter your email address",
          ),

          const Gap(Spacing.normal),

          PasswordField(
            labelText: "Password",
            hintText: "Enter your password",
            controller: provider.passwordController,
            isObscure: isObscure,
            toggleObscure: provider.toggleObscure,

          ),

          const Gap(Spacing.medium),

          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: CommonButton.cupertino(
              onTap: () {
                context.navigator.pushNamed(ForgotPasswordScreen.routeName);
              },
              child: Text(
                "Forgot Password?",
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.colorScheme.onSurface,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),

          const Gap(28),

          PrimaryButton(
            width: context.width,
            onTap: () {
              provider.signIn();
            },
            child: Text(
              "Sign In",
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const Gap(Spacing.xLarge),

          SocialLoginButtons(onGoogleSignIn: () {

          }, onAppleSignIn: () {

          },),

        ],
      ),
    );
  }
}


class _DoNotHaveAccount extends StatelessWidget {
  const _DoNotHaveAccount();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RichText(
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
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    context.navigator.pushNamed(SignUpScreen.routeName);
                  },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

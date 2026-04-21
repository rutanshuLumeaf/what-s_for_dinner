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
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SignInProvider>();

    return Form(
      key: provider.formKey,

      child: Expanded(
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
              passController: provider.emailController,
              hintText: "Enter your email address",
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter your email address";
                } else if (!AppConstants.emailRegExp.hasMatch(value)) {
                  return "Please enter a valid email address";
                }
                return null;
              },
            ),

            const Gap(Spacing.normal),

            PasswordField(
              labelText: "Password",
              hintText: "Enter your password",
              passController: provider.passwordController,
              isObscure: provider._isObscure,
              toggleObscure: provider.toggleObscure,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter your password";
                }
                return null;
              },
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
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),

            const Gap(28),

            PrimaryButton(
              width: context.width,
              onTap: () {
                provider._signIn();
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

            const Gap(Spacing.xLarge),

            SignInWithGoogle(),

            const Gap(Spacing.medium),

            SignInWithApple(),
            Gap(Spacing.xxxLarge),
            Row(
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
            ),
          ],
        ),
      ),
    );
  }
}

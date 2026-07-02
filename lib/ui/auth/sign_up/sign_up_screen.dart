part of 'sign_up.dart';

class SignUpScreen extends StatelessWidget {
  static const String routeName = '/sign_up';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<SignUpProvider>(
      create: (context) => SignUpProvider(context: context),
      child: const SignUpScreen(),
    );
  }

  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: const GradientAppBar(title: "Sign Up"),
      body: SingleChildScrollView(child: _Body()),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SignUpProvider>();

    final obscure = context.select<SignUpProvider, bool>(
      (value) => value.isPasswordObscure,
    );

    final confirmObscure = context.select<SignUpProvider, bool>(
      (value) => value.isConfirmPasswordObscure,
    );

    final isTermsAndPrivacyChecked = context.select<SignUpProvider, bool>(
      (value) => value.isTermsAndPrivacyChecked,
    );

    return Padding(
      padding:
          const EdgeInsets.symmetric(
            horizontal: Spacing.normal,
            vertical: Spacing.large,
          ) +
          EdgeInsets.only(bottom: context.padding.bottom),

      child: Form(
        key: provider.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Let’s Get Cooking!",
              style: context.textTheme.headlineSmall?.copyWith(
                color: context.colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),

            const Gap(Spacing.xSmall),

            Text(
              "Create your account and start planning delicious meals today.",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),

            const Gap(Spacing.xLarge),

            AppInputField(
              hintText: "Enter your full name",
              controller: provider.nameController,
              labelText: "Full name",
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter your full name";
                }
                return null;
              },
            ),

            const Gap(Spacing.normal),

            EmailField(
              controller: provider.emailController,
              hintText: "Enter your email address",
            ),

            const Gap(Spacing.normal),

            PasswordField(
              hintText: "Create a password",
              controller: provider.passwordController,
              isObscure: obscure,
              toggleObscure: provider.togglePasswordObscure,
              textInputAction: TextInputAction.next,
            ),

            const Gap(Spacing.small),

            PasswordValidations(controller: provider.passwordController),

            const Gap(Spacing.medium),

            PasswordField(
              hintText: "Re-enter your password",
              labelText: "Confirm Password",
              controller: provider.confirmPasswordController,
              isObscure: confirmObscure,
              toggleObscure: provider.toggleConfirmPasswordObscure,
              textInputAction: TextInputAction.done,
              matchController: provider.passwordController,
            ),
            Gap(Spacing.normal),
            CommonButton.cupertino(
              onTap: () {
                provider.toggleTermsAndPrivacy();
              },
              child: Row(
                children: [
                  Checkbox(
                    value: isTermsAndPrivacyChecked,
                    onChanged: (value) => provider.toggleTermsAndPrivacy(),
                  ),
                  Gap(Spacing.small),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        text: "By signing up, you agree to our ",
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.surfaceTint,
                          fontWeight: FontWeight.w500,
                        ),
                        children: [
                          TextSpan(
                            text: "Terms & Privacy Policy.",
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => {},
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.surfaceTint,
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Gap(28),

            PrimaryButton(
              width: context.width,
              onTap: () {
                provider.onCreateAccount();
              },
              child: Text(
                "Create Account",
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
            Gap(Spacing.xxLarge),
            Center(
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Don’t have an account? ",
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: context.colorScheme.surfaceTint,
                      ),
                    ),
                    TextSpan(
                      text: "Sign In",
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: context.colorScheme.primary,
                        decoration: TextDecoration.underline,
                        decorationColor: context.colorScheme.primary,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          context.navigator.pop();
                        },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

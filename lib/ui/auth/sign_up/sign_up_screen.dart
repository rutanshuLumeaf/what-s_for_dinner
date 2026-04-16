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
    final provider = context.read<SignUpProvider>();

    final obscure = context.select<SignUpProvider, bool>(
      (value) => value._isObscure,
    );

    final confirmObscure = context.select<SignUpProvider, bool>(
      (value) => value._isConfirmObscure,
    );

    final agree = context.select<SignUpProvider, bool>(
      (value) => value._isAgree,
    );

    return GradientScaffold(
      appBar: const GradientAppBar(title: "Sign Up"),
      body: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.symmetric(
                horizontal: Spacing.normal,
                vertical: Spacing.large,
              ) +
              EdgeInsets.only(bottom: context.padding.bottom),

          child: Form(
            key: provider._formKey,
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
                    fontWeight: FontWeight.w400
                  ),
                ),

                const Gap(Spacing.xLarge),

                AppInputField(
                  hintText: "Enter your full name",
                  controller: provider._nameController,
                  labelText: "Full name",
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if(value == null || value.isEmpty) {
                      return "Please enter your full name";
                    }
                    return null;
                  },
                ),

                const Gap(Spacing.normal),

                EmailField(
                  labelText: "Email Address",
                  passController: provider._emailController,
                  hintText: "Enter your email address",
                  textInputAction: TextInputAction.next,
                ),

                const Gap(Spacing.normal),

                PasswordField(
                  hintText: "Create a password",
                  labelText: "Password",
                  passController: provider._passwordController,
                  isObscure: obscure,
                  toggleObscure: provider.toggleObscure,
                  textInputAction: TextInputAction.next,
                ),

                const Gap(Spacing.small),

                PasswordValidations(controller: provider._passwordController),

                const Gap(Spacing.medium),

                PasswordField(
                  hintText: "Re-enter your password",
                  labelText: "Confirm Password",
                  passController: provider._confirmPasswordController,
                  isObscure: confirmObscure,
                  toggleObscure: provider.toggleConfirmObscure,
                  textInputAction: TextInputAction.done,
                ),
                Gap(Spacing.normal),
                Row(
                  children: [
                    Checkbox(value: agree, onChanged: (value) => { provider.toggleAgree() }),
                    Gap(Spacing.small),
                    Expanded(
                      child: RichText(

                        text: TextSpan(
                        text: "By signing up, you agree to our ",
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.surfaceTint,
                          fontWeight: FontWeight.w500
                        ),
                        children: [
                          TextSpan(
                            text: "Terms & Privacy Policy.",
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => {

                              },
                            style: context.textTheme.bodyMedium?.copyWith(
                                color: context.colorScheme.surfaceTint,
                                fontWeight: FontWeight.w500,
                              decoration: TextDecoration.underline
                            ),
                          )
                        ]
                      ),
                      ),
                    )
                  ],
                ),
                const Gap(28),

                PrimaryButton(
                  width: context.width,
                  onTap: () {
                    provider._validateForm();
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
        ),
      ),
    );
  }
}

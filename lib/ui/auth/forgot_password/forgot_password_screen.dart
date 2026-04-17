part of 'forgot_password.dart';

class ForgotPasswordScreen extends StatelessWidget {
  static const String routeName = '/forgot_password';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<ForgotPasswordProvider>(
      create: (context) => ForgotPasswordProvider(context: context),
      child: ForgotPasswordScreen(),
    );
  }

  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ForgotPasswordProvider>();
    return GradientScaffold(
      appBar: GradientAppBar(title: "Forgot Password"),
      body: Padding(
        padding:
            const EdgeInsets.symmetric(
              horizontal: Spacing.normal,
              vertical: Spacing.medium,
            ) +
            EdgeInsets.only(bottom: Spacing.xxxLarge),
        child: Form(
          key: provider._formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Reset Your Password",
                style: context.textTheme.headlineSmall?.copyWith(
                  color: context.colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Gap(Spacing.xSmall),
              Text(
                "Enter your registered email address and we’ll send you a password reset link.",
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Gap(Spacing.xLarge),
              EmailField(
                passController: provider._emailController,
                labelText: "Email Address ",
                hintText: "Enter your registered email",
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding:
            const EdgeInsets.symmetric(
              horizontal: Spacing.normal,
              vertical: Spacing.medium,
            ) +
            EdgeInsets.only(bottom: Spacing.xxxLarge),
        child: PrimaryButton(
          child: Text(
            "Send Reset Link",
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.onPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          onTap: () {
            provider._validateForm();
          },
        ),
      ),
    );
  }
}

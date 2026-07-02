part of 'reset_password.dart';

class ResetPasswordScreen extends StatelessWidget {
  static const String routeName = '/reset_password';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<ResetPasswordProvider>(
      create: (context) => ResetPasswordProvider(context: context),
      child: const ResetPasswordScreen(),
    );
  }

  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ResetPasswordProvider>();
    final obscure = context.select<ResetPasswordProvider, bool>(
      (value) => value.isPasswordObscure,
    );
    final confirmObscure = context.select<ResetPasswordProvider, bool>(
      (value) => value.isConfirmPasswordObscure,
    );

    return GradientScaffold(
      appBar: GradientAppBar(title: "Reset password"),
      bottomNavigationBar: PrimaryButton(
        margin:
            const EdgeInsets.symmetric(horizontal: Spacing.normal,vertical: Spacing.medium) +
            EdgeInsets.only(bottom: context.padding.bottom + Spacing.large),
        child: Text(
          "Save Changes",
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
        onTap: () {
          provider.onSaveChanges();
        },
      ),
      body: Padding(
        padding:
            const EdgeInsets.symmetric(
              horizontal: Spacing.normal,
              vertical: Spacing.medium,
            ) ,
        child: Form(
          key: provider.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Create New Password",
                style: context.textTheme.headlineSmall?.copyWith(
                  color: context.colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Gap(Spacing.xSmall),
              Text(
                "Your new password must be different from previous password.",
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Gap(Spacing.xLarge),
              PasswordField(
                controller: provider.passwordController,
                labelText: "New Password",
                hintText: "Enter your new password",
                isObscure: obscure,
                toggleObscure: provider.togglePasswordObscure,
                textInputAction: TextInputAction.next,
              ),
              Gap(Spacing.normal),
              PasswordField(
                controller: provider.confirmPasswordController,
                matchController: provider.passwordController,
                labelText: "Confirm Password",
                hintText: "Enter your Confirm Password",
                isObscure: confirmObscure,
                toggleObscure: provider.toggleConfirmPasswordObscure,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

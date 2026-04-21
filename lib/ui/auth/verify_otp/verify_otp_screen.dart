part of 'verify_otp.dart';

class VerifyOtpScreen extends StatelessWidget {
  static const String routeName = '/verify_otp';

  static Widget builder(BuildContext context) {
    final email = context.args as String;

    return ChangeNotifierProvider<VerifyOtpProvider>(
      create: (context) => VerifyOtpProvider(context: context, email: email),
      child: const VerifyOtpScreen(),
    );
  }

  const VerifyOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<VerifyOtpProvider>();

    return GradientScaffold(
      appBar: const GradientAppBar(title: "OTP Verification"),
      body: _Body(),
      bottomNavigationBar: Padding(
        padding:
            const EdgeInsets.symmetric(
              horizontal: Spacing.normal,
              vertical: Spacing.medium,
            ) +
            EdgeInsets.only(bottom: Spacing.xxxLarge),
        child: PrimaryButton(
          child: Text(
            "Verify Code",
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

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<VerifyOtpProvider>();

    final seconds = context.select<VerifyOtpProvider, int>(
      (value) => value.secondsRemaining,
    );

    final canResend = context.select<VerifyOtpProvider, bool>(
      (value) => value.canResend(),
    );

    return Padding(
      padding:
          EdgeInsets.symmetric(
            horizontal: Spacing.normal,
            vertical: Spacing.medium,
          ) +
          const EdgeInsets.only(bottom: Spacing.xxxLarge),
      child: Form(
        key: provider.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Enter Verification Code",
              style: context.textTheme.headlineSmall?.copyWith(
                color: context.colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),

            const Gap(Spacing.xSmall),

            Text(
              "We’ve sent a 6-digit code to ${CommonFunctions.maskEmail(provider.email)}",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),

            const Gap(Spacing.xLarge),

            Pinput(
              controller: provider.otpController,
              length: 6,
              autofocus: true,
              separatorBuilder: (index) => Gap(Spacing.small),
              pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
              validator: (value) {
                return value == '444444' ? null : 'Invalid OTP';
              },
              errorText: "Invalid OTP please check and enter the OTP again",
              errorPinTheme: PinTheme(
                width: 50,
                height: 50,
                textStyle: context.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: context.colorScheme.error,
                ),
                decoration: BoxDecoration(
                  borderRadius: ShapeBorderRadius.normal,
                  border: Border.all(color: context.colorScheme.error),
                ),
              ),
              errorTextStyle: context.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: context.colorScheme.error,
              ),
              focusedPinTheme: PinTheme(
                width: 50,
                height: 50,
                textStyle: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: context.colorScheme.onSurface,
                ),
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainer,
                  borderRadius: ShapeBorderRadius.normal,
                  border: Border.all(
                    color: context.colorScheme.primaryContainer,
                  ),
                ),
              ),
              defaultPinTheme: PinTheme(
                width: 50,
                height: 50,
                textStyle: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: context.colorScheme.onSurface,
                ),
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainer,
                  borderRadius: ShapeBorderRadius.normal,
                ),
              ),
            ),

            const Gap(Spacing.xxLarge),

            Center(
              child: canResend
                  ? CommonButton.cupertino(
                      onTap: provider.resendCode,
                      child: Text(
                        "Resend Code",
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    )
                  : Text(
                      "You can resend the code in $seconds seconds",
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

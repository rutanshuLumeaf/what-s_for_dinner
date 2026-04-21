part of 'forgot_password.dart';

final class ForgotPasswordProvider extends BaseProvider {
  ForgotPasswordProvider({required super.context});

  final TextEditingController emailController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void _validateForm() {
    if (formKey.currentState!.validate()) {
      context.showSuccessMessage(title: "Reset link sent");
      context.navigator.pushNamed(VerifyOtpScreen.routeName,arguments: emailController.text);
    }
  }

}
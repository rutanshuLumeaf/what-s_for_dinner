part of 'forgot_password.dart';

final class ForgotPasswordProvider extends BaseProvider {
  ForgotPasswordProvider({required super.context});

  final TextEditingController _emailController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _validateForm() {
    if (_formKey.currentState!.validate()) {
      context.showSuccessMessage(title: "Reset link sent");
      context.navigator.pushNamed(VerifyOtpScreen.routeName,arguments: _emailController.text);
    }
  }

}
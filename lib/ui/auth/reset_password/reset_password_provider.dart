part of 'reset_password.dart';

final class ResetPasswordProvider extends BaseProvider {
  ResetPasswordProvider({required super.context});

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

   bool _isPasswordObscure = true;
   bool _isConfirmPasswordObscure = true;

  void togglePasswordObscure() {
    _isPasswordObscure = !_isPasswordObscure;
    notifyListeners();
  }

  void toggleConfirmPasswordObscure() {
    _isConfirmPasswordObscure = !_isConfirmPasswordObscure;
    notifyListeners();
  }

  void _validateForm() {
    if (formKey.currentState!.validate()) {
      context.showSuccessMessage(title: "Password reset successfully");
      context.navigator.pushNamedAndRemoveUntil(SignInScreen.routeName, (route) => false,);
    }
  }

}


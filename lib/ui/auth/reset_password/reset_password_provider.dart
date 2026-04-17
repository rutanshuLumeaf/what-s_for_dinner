part of 'reset_password.dart';

final class ResetPasswordProvider extends BaseProvider {
  ResetPasswordProvider({required super.context});

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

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
    if (_formKey.currentState!.validate()) {
      context.showSuccessMessage(title: "Password reset");
    }
  }

}


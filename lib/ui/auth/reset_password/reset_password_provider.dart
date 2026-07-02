part of 'reset_password.dart';

final class ResetPasswordProvider extends BaseProvider {
  ResetPasswordProvider({required super.context});

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

   bool isPasswordObscure = true;
   bool isConfirmPasswordObscure = true;

  void togglePasswordObscure() {
    isPasswordObscure = !isPasswordObscure;
    notifyListeners();
  }

  void toggleConfirmPasswordObscure() {
    isConfirmPasswordObscure = !isConfirmPasswordObscure;
    notifyListeners();
  }

  void onSaveChanges() {
    if (formKey.currentState!.validate()) {
      context.navigator.pushNamedAndRemoveUntil(SignInScreen.routeName, (route) => false,);
    }
  }

}


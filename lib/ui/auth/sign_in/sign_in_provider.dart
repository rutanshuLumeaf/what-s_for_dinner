part of 'sign_in.dart';

final class SignInProvider extends BaseProvider {
  SignInProvider({required super.context});

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isObscure = true;

  void signIn() {
    if (formKey.currentState?.validate() ?? false) {
      preference.isLogin = true;
      context.navigator.pushNamedAndRemoveUntil(DashboardScreen.routeName, (route) => false);
    }
  }

  void toggleObscure() {
    isObscure = !isObscure;
    notifyListeners();
  }


  @override
  void dispose() {
    passwordController.dispose();
    emailController.dispose();
    super.dispose();
  }
}
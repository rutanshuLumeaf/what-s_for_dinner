part of 'sign_in.dart';

final class SignInProvider extends BaseProvider {
  SignInProvider({required super.context});

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void _signIn() {
    if (formKey.currentState!.validate()) {
      Preference().isLogin = true;
      context.navigator.pushNamed(DashboardScreen.routeName);
    }
  }

  @override
  void dispose() {
    passwordController.dispose();
    emailController.dispose();
    super.dispose();
  }

  bool _isObscure = true;


  void toggleObscure() {
    _isObscure = !_isObscure;
    notifyListeners();
  }

}
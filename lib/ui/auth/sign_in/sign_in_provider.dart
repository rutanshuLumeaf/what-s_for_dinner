part of 'sign_in.dart';

final class SignInProvider extends BaseProvider {
  SignInProvider({required super.context});

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _signIn() {
    if (_formKey.currentState!.validate()) {
      Preference().isLogin = true;
      context.navigator.pushNamed(DashboardScreen.routeName);
    }
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  bool _isObscure = true;


  void toggleObscure() {
    _isObscure = !_isObscure;
    notifyListeners();
  }

}
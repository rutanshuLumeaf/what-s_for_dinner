part of 'sign_in.dart';

final class SignInProvider extends BaseProvider {
  SignInProvider({required super.context});

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _validateForm() {
    if (_formKey.currentState!.validate()) {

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
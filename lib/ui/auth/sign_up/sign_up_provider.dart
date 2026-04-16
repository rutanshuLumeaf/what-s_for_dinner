part of 'sign_up.dart';

final class SignUpProvider extends BaseProvider {
  SignUpProvider({required super.context});

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isObscure = true;
  bool _isConfirmObscure = true;
  bool _isAgree = false;

  void toggleAgree() {
    _isAgree = !_isAgree;
    notifyListeners();
  }

  void _validateForm() {
    if (_formKey.currentState!.validate()) {
    }
  }
  void toggleObscure() {
    _isObscure = !_isObscure;
    notifyListeners();
  }

  void toggleConfirmObscure() {
    _isConfirmObscure = !_isConfirmObscure;
    notifyListeners();
  }


  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}
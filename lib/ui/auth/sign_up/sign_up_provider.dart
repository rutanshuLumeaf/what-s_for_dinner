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

  bool isPasswordValid(String password) {
    final hasMinLength = password.length >= 8;
    final hasUppercase = RegExp(r'[A-Z]').hasMatch(password);
    final hasNumber = RegExp(r'[0-9]').hasMatch(password);
    final hasSpecialChar =
    RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-\\/]').hasMatch(password);

    return hasMinLength && hasUppercase && hasNumber && hasSpecialChar;
  }

  void toggleAgree() {
    _isAgree = !_isAgree;
    notifyListeners();
  }

  void toggleObscure() {
    _isObscure = !_isObscure;
    notifyListeners();
  }

  void toggleConfirmObscure() {
    _isConfirmObscure = !_isConfirmObscure;
    notifyListeners();
  }

  bool validateAndSubmit() {
    final isValidForm = _formKey.currentState!.validate();
    if (!isValidForm) return false;



    if (!_isAgree) {
      context.showErrorMessage(title: "Please accept Terms & Privacy Policy");
      return false;
    }

    _createAccount();
    return true;
  }

  void _createAccount() {
    context.showSuccessMessage(title: "account created");
    Preference().isLogin = true;
    context.navigator.pushNamed(DashboardScreen.routeName);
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
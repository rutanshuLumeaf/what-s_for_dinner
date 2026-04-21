part of 'sign_up.dart';

final class SignUpProvider extends BaseProvider {
  SignUpProvider({required super.context});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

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
    final isValidForm = formKey.currentState!.validate();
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
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
part of 'sign_up.dart';

final class SignUpProvider extends BaseProvider {
  SignUpProvider({required super.context});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isPasswordObscure = true;
  bool isConfirmPasswordObscure = true;
  bool isTermsAndPrivacyChecked = false;

  void toggleTermsAndPrivacy() {
    isTermsAndPrivacyChecked = !isTermsAndPrivacyChecked;
    notifyListeners();
  }

  void togglePasswordObscure() {
    isPasswordObscure = !isPasswordObscure;
    notifyListeners();
  }

  void toggleConfirmPasswordObscure() {
    isConfirmPasswordObscure = !isConfirmPasswordObscure;
    notifyListeners();
  }

  void onCreateAccount() {
    final isValidForm = formKey.currentState?.validate() ?? false ;
    if (!isValidForm) return;



    if (!isTermsAndPrivacyChecked) {
      context.showErrorMessage(title: "Please accept Terms & Privacy Policy");
      return;
    }

    preference.isLogin = true;
    context.navigator.pushNamedAndRemoveUntil(DashboardScreen.routeName,(route) => false,);
    return;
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
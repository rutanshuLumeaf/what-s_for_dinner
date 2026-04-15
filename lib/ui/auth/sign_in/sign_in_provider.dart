part of 'sign_in.dart';

final class SignInProvider extends BaseProvider {
  SignInProvider({required super.context});

  bool _isObscure = true;


  void toggleObscure() {
    _isObscure = !_isObscure;
    notifyListeners();
  }

}
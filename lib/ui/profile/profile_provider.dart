part of 'profile.dart';

final class ProfileProvider extends BaseProvider {
  ProfileProvider({required super.context});

  void logout() {
   Preference().clear();
   context.navigator.pushNamedAndRemoveUntil(SignInScreen.routeName, (route) => false,);
  }

}
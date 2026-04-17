
import 'package:shared_preferences/shared_preferences.dart';

part 'preference_keys.dart';
class Preference {
  Preference._();

  static final Preference _instance = Preference._();

  factory Preference() => _instance;

  SharedPreferences? prefs;

  Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  set isLogin(bool status) => prefs?.setBool(PreferenceKeys.isLogin, status);
  bool get isLogin => prefs?.getBool(PreferenceKeys.isLogin) ?? false;

  set showOnBoarding(bool status) =>
      prefs?.setBool(PreferenceKeys.showOnBoarding, status);
  bool get showOnBoarding =>
      prefs?.getBool(PreferenceKeys.showOnBoarding) ?? true;


  void clear() {
    prefs?.clear();
  }
}

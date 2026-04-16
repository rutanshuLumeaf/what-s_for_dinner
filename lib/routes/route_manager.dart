part of 'routes.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppRoutes {
  String get initRoute => SplashScreen.routeName;

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    debugPrint("Current Route :  ${settings.name}");
    if (!["/", SplashScreen.routeName].contains(settings.name)) {
    }
    CommonFunctions.closeKeyboard();
    if (_authRoutes.containsKey(settings.name)) {
      return FadePageRoute(
        builder: _authRoutes[settings.name]!,
        settings: settings,
      );
    }
    return _mainRoutes(settings);
  }

  Map<String, WidgetBuilder> get _authRoutes {
    return {
      OnBoardingScreen.routeName: OnBoardingScreen.builder,
      SignInScreen.routeName: SignInScreen.builder,
      SignUpScreen.routeName: SignUpScreen.builder,
    };
  }

  Route<dynamic>? _mainRoutes(RouteSettings settings) {
    WidgetBuilder? builder;

    switch (settings.name) {
      case SplashScreen.routeName:
        builder = SplashScreen.builder;
        break;

      default:
        return null;
    }

    return FadePageRoute(
      builder: (context) => builder!(context),
      settings: settings,
    );
  }
}

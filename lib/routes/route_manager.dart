part of 'routes.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppRoutes {
  String get initRoute =>  Preference().isLogin
      ? DashboardScreen.routeName
      : Preference().showOnBoarding
      ? SplashScreen.routeName
      : SignInScreen.routeName;

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    debugPrint("Current Route : ----------------------------------------------${settings.name}");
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
      ForgotPasswordScreen.routeName: ForgotPasswordScreen.builder,
      VerifyOtpScreen.routeName: VerifyOtpScreen.builder,
      ResetPasswordScreen.routeName: ResetPasswordScreen.builder,
    };
  }

  Route<dynamic>? _mainRoutes(RouteSettings settings) {
    WidgetBuilder? builder;

    switch (settings.name) {
      case SplashScreen.routeName:
        builder = SplashScreen.builder;
        break;
      case HomeScreen.routeName:
        builder = HomeScreen.builder;
        break;
      case DashboardScreen.routeName:
        builder = DashboardScreen.builder;
        break;
      case CalendarScreen.routeName:
        builder = CalendarScreen.builder;
        break;
      case ProfileScreen.routeName:
        builder = ProfileScreen.builder;
        break;
      case CreateRecipeScreen.routeName:
        builder = CreateRecipeScreen.builder;
        break;
      case AddIngredientScreen.routeName:
        builder = AddIngredientScreen.builder;
        break;
      case RecipePreviewScreen.routeName:
        builder = RecipePreviewScreen.builder;
        break;
      case GroceryListScreen.routeName:
        builder = GroceryListScreen.builder;
        break;
      case GroceryListDetailScreen.routeName:
        builder = GroceryListDetailScreen.builder;
        break;
      case SelectDateScreen.routeName:
        builder = SelectDateScreen.builder;
        break;
      case GenerateGroceryListScreen.routeName:
        builder = GenerateGroceryListScreen.builder;
        break;
      case AddItemScreen.routeName:
        builder = AddItemScreen.builder;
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

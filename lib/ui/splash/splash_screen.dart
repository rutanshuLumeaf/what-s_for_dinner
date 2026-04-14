part of 'splash.dart';

class SplashScreen extends StatelessWidget {
  static const String routeName = '/splash';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<SplashProvider>(
      create: (context) => SplashProvider(context: context),
      child: SplashScreen(),
    );
  }

  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(Assets.images.splash.splashBg.path))
        ),
      ),
    );
  }
}

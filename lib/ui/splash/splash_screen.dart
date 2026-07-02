part of 'splash.dart';

class SplashScreen extends StatelessWidget {
  static const String routeName = '/splash';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<SplashProvider>(
      create: (context) => SplashProvider(context: context),
      child: const SplashScreen(),
    );
  }

  const SplashScreen({super.key});

  void _navigate(BuildContext context) {
    Future.delayed(2.seconds, () {
      context.navigator.pushNamedAndRemoveUntil(OnBoardingScreen.routeName,(route) => false,);
    });
  }

  @override
  Widget build(BuildContext context) {
    _navigate(context); // trigger navigation

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: AppGradients.splashGradient,
          image: DecorationImage(
            image: AssetImage(Assets.images.splash.splashBg.path),
            fit: BoxFit.cover,
            opacity: 0.07,
          ),
        ),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Assets.images.splash.logo.image(height: 120),




                ),
                Gap(Spacing.normal),
                Text(
                  "What's for dinner",
                  style: context.textTheme.displaySmall?.copyWith(
                    color: AppColors.splashItems,
                    fontWeight: FontWeight.w700,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),

            const Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: LoadingIndicator(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
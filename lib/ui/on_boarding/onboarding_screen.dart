part of 'onboarding.dart';

class OnBoardingScreen extends StatelessWidget {
  static const String routeName = '/onboard';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<OnBoardingProvider>(
      create: (context) => OnBoardingProvider(context: context),
      child: const OnBoardingScreen(),
    );
  }

  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      body: Column(
        children: [
          Expanded(child: _OnBoardingImage()),
          _OnBoardingDetails(),
        ],
      ),
    );
  }
}

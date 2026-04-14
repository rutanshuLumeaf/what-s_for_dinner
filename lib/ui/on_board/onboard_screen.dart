part of 'onboard.dart';

class OnBoardScreen extends StatelessWidget {
  static const String routeName = '/onboard';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<OnBoardProvider>(
      create: (context) => OnBoardProvider(context: context),
      child: OnBoardScreen(),
    );
  }

  const OnBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

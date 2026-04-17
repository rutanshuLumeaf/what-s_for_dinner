part of 'dashboard.dart';

class DashboardScreen extends StatelessWidget {
  static const String routeName = "/dashboard";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<DashboardProvider>(
      create: (context) => DashboardProvider(context: context),
      child: DashboardScreen(),
    );
  }

  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

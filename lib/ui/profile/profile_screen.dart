part of 'profile.dart';

class ProfileScreen extends StatelessWidget {
  static const routeName = '/profile';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<ProfileProvider>(
      create: (context) => ProfileProvider(context: context),
      child: ProfileScreen(),
    );
  }

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ProfileProvider>();
    return GradientScaffold(body: Center(
      child: FilledButton(onPressed: () {
        provider.logout();
      }, child: Text("Logout")),
    ));
  }
}

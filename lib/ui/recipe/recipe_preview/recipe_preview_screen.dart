part of 'recipe_preview.dart';

class RecipePreviewScreen extends StatelessWidget {
  static const String routeName = "/recipe_preview";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<RecipePreviewProvider>(
      create: (context) => RecipePreviewProvider(context: context),
      child: RecipePreviewScreen(),
    );
  }

  const RecipePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: GradientAppBar(title: "Recipe Preview"),
      body: _Body()
    );
  }
}


class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: Spacing.normal,
        vertical: Spacing.medium,
      )+EdgeInsets.only(bottom: context.padding.bottom),
      child: Column(children: [_RecipeImage(), _RecipeInfo()]),
    );
  }
}

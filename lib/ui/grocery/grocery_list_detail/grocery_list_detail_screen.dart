part of 'grocery_list_detail.dart';

class GroceryListDetailScreen extends StatelessWidget {
  static const String routeName = "/grocery_list_detail";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<GroceryListDetailProvider>(
      create: (context) => GroceryListDetailProvider(context: context),
      child: const GroceryListDetailScreen(),
    );
  }

  const GroceryListDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: GradientAppBar(title: "Grocery List Detail"),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Spacing.normal),
        child: Column(
          children: [
            GroceryDetail(),
            Gap(Spacing.normal),
            ItemDetails(),
            Gap(Spacing.large)
          ],
        ),
      ),
    );
  }
}

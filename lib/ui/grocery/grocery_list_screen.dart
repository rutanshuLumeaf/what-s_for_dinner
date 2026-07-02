part of 'grocery.dart';

class GroceryListScreen extends StatelessWidget {
  static const String routeName = '/grocery_list';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<GroceryListProvider>(
      create: (context) => GroceryListProvider(context: context),
      child: const GroceryListScreen(),
    );
  }

  const GroceryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: GradientAppBar(
        title: "Grocery Lists",
        titleStyle: context.textTheme.headlineSmall?.copyWith(
          color: context.colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
        showDivider: true,
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Spacing.normal),
        child: Column(
          children: [
            const CreateNewGrocery(),
            Gap(Spacing.xLarge),
            const _GroceryList(),
          ],
        ),
      ),
    );
  }
}

class _GroceryList extends StatelessWidget {
  const _GroceryList();

  @override
  Widget build(BuildContext context) {
    final groceries = context.select<GroceryListProvider, List<GroceryModel>>(
          (provider) => provider.groceries,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "My Grocery List",
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),

        ListView.separated(
          itemCount: groceries.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(vertical: Spacing.medium)+EdgeInsets.only(bottom: context.padding.bottom),
          separatorBuilder: (context, index) => Gap(Spacing.small),
          itemBuilder: (context, index) {
            final grocery = groceries[index];
            return GroceryCell(grocery: grocery);
          },
        ),
      ],
    );
  }
}


class _GroceryOptionsMenu extends StatelessWidget {
  const _GroceryOptionsMenu();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PopUpMenuItem(
          title: "Mark All as Complete",
          icon: Assets.icons.grocery.icCheck.path,
          onTap: () {
            context.navigator.pop();
          },
        ),

        PopUpMenuItem(
          title: "Delete Recipe",
          icon: Assets.icons.home.icDelete.path,
          isDelete: true,
          onTap: () {
            context.navigator.pop();
          },
        ),
      ],
    );
  }
}

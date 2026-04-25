part of 'add_item.dart';

class AddItemScreen extends StatelessWidget {
  static const String routeName = "/add_item";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<AddItemProvider>(
      create: (context) => AddItemProvider(context: context),
      child: AddItemScreen(),
    );
  }

  const AddItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: GradientAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Spacing.normal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Add Item",
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.colorScheme.onSurface,
              ),
            ),
            Gap(Spacing.xSmall),
            Text(
              "Add a new item to your inventory",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),
            Gap(Spacing.xxLarge),
            AppInputField(hintText: "Enter Item name", labelText: "Item Name"),
            Gap(Spacing.normal),
            AppInputField(hintText: "Enter amount", labelText: "Quantity"),
          ],
        ),
      ),
    );
  }
}

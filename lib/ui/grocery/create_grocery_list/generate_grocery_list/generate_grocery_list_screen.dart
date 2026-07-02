part of 'generate_grocery_list.dart';

class GenerateGroceryListScreen extends StatelessWidget {
  static const String routeName = "/generate_grocery_list";

  static Widget builder(BuildContext context) {
    final args = context.args as GroceryListArgs?;
    return ChangeNotifierProvider<GenerateGroceryListProvider>(
      create: (context) =>
          GenerateGroceryListProvider(context: context, args: args),
      child: GenerateGroceryListScreen(),
    );
  }

  const GenerateGroceryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<GenerateGroceryListProvider>();
    final isGenerated = context.select<GenerateGroceryListProvider, bool>(
          (value) => value.isGenerated,
    );

    return GradientScaffold(
      appBar: GradientAppBar(title: "Generate Grocery List"),
      body: Padding(
        padding: const EdgeInsets.all(Spacing.normal),
        child: Form(
          key: provider.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isGenerated) ...[
                _DateDisplay(),
                Gap(28),
                AppInputField(
                  hintText: "Enter grocery list name",
                  controller: provider.groceryListNameController,
                  labelText: "Grocery List Name",
                  prefixIcon: Assets.icons.grocery.icItem.svg(),
                  hintStyle: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter grocery list name";
                    }
                    return null;
                  },
                ),
                Gap(Spacing.normal),
                AppInputField(
                  hintText: "Enter number",
                  labelText: "Serving Size",
                  keyboardType: TextInputType.number,
                  controller: provider.servingSizeController,
                  prefixIcon: Assets.icons.grocery.icPeople.svg(),
                  hintStyle: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter serving size";
                    }
                    return null;
                  },
                ),
              ],
              if (isGenerated) ...[Gap(Spacing.normal), GeneratedView()],
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(Spacing.normal) +
            EdgeInsets.only(bottom: context.padding.bottom),
        child: PrimaryButton(
          onTap: () => isGenerated ? provider.saveList() : provider.onSubmit(),
          child: Text(
            isGenerated ? "Save List" : "Generate Grocery",
            style: context.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
              color: context.colorScheme.secondary,
            ),
          ),
        ),
      ),
    );
  }
}


class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "No Items added",
          textAlign: TextAlign.center,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: context.colorScheme.onSurface,
          ),
        ),
        const Gap(Spacing.xSmall),
        Text(
          textAlign: TextAlign.center,
          "You haven't added any items for this grocery.",
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w400,
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

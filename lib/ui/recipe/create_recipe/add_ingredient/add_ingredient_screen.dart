part of 'add_ingredient.dart';

class AddIngredientScreen extends StatelessWidget {
  static const routeName = '/add_ingredient';

  static Widget builder(BuildContext context) {
    final existing = context.args as IngredientModel?;
    return ChangeNotifierProvider(
      create: (context) => AddIngredientProvider(
        context: context,
        existing: existing,
      ),
      child: const AddIngredientScreen(),
    );
  }

  const AddIngredientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AddIngredientProvider>();

    final isEditing = context.args != null;

    final categories = context.select<AddIngredientProvider, List<String>>(
          (value) => value.categories,
    );
    final selectedCategory = context.select<AddIngredientProvider, String?>(
          (value) => value.selectedCategory,
    );

    return GradientScaffold(
      appBar: GradientAppBar(title: isEditing ? "Edit Ingredient" : "Add Ingredient"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: Spacing.normal,
          vertical: Spacing.medium,
        ),
        child: Form(
          key: provider.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppInputField(
                labelText: "Ingredient Name",
                hintText: "Enter ingredient name",
                controller: provider.ingredientNameController,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Ingredient name is required";
                  }
                  return null;
                },
              ),
              const Gap(Spacing.normal),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppInputField(
                      labelText: "Quantity",
                      hintText: "Enter amount",
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      controller: provider.quantityController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Quantity is required";
                        }
                        return null;
                      },
                    ),
                  ),
                  const Gap(Spacing.normal),
                  Expanded(
                    child: AppDropdownField<String>(
                      labelText: "Unit",
                      hintText: "Select a unit",
                      selectedValue: selectedCategory,
                      dropdownTextColor: context.colorScheme.onSurfaceVariant,
                      valueListenable: ValueNotifier(selectedCategory),
                      items: categories
                          .map(
                            (item) => DropdownItem<String>(
                          value: item,
                          height: 32,
                          child: Text(item),
                        ),
                      )
                          .toList(),
                      onChanged: (value) => provider.selectCategory(value),
                      validator: (value) {
                        if (value == null) {
                          return "Unit is required";
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const Gap(Spacing.normal),
              AppInputField(
                labelText: "Notes",
                hintText: "Enter notes",
                textInputAction: TextInputAction.done,
                controller: provider.notesController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Notes are required";
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const _AddIngredientBottomBar(),
    );
  }
}

class _AddIngredientBottomBar extends StatelessWidget {
  const _AddIngredientBottomBar();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AddIngredientProvider>();

    return Padding(
      padding:
      EdgeInsets.only(bottom: context.padding.bottom) +
          const EdgeInsets.all(Spacing.normal),
      child: Row(
        children: [
          Expanded(
            child: FilledButton(
              onPressed: () => context.navigator.pop(),
              style: FilledButton.styleFrom(
                backgroundColor: context.colorScheme.surfaceContainerLow,
              ),
              child: Text(
                "Cancel",
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.surfaceTint,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          const Gap(Spacing.normal),
          Expanded(
            child: PrimaryButton(
              onTap: () => provider.save(),
              child: Text(
                "Save",
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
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

    final units = context.select<AddIngredientProvider, List<IngredientUnit>>(
          (p) => p.units,
    );
    final selectedUnit = context.select<AddIngredientProvider, IngredientUnit?>(
          (p) => p.selectedUnit,
    );

    return GradientScaffold(
      appBar: GradientAppBar(
        title: isEditing ? "Edit Ingredient" : "Add Ingredient",
      ),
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
                hintStyle: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: context.colorScheme.onSurfaceVariant,
                ),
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
                      hintStyle: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: context.colorScheme.onSurfaceVariant,
                      ),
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
                    child: AppDropdownField<IngredientUnit>(
                      labelText: "Unit",
                      hintText: "Select a unit",
                      hintStyle: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                      selectedValue: selectedUnit,
                      dropdownTextColor: context.colorScheme.onSurfaceVariant,
                      valueListenable: ValueNotifier(selectedUnit),
                      items: units
                          .map(
                            (unit) => DropdownItem<IngredientUnit>(
                          value: unit,
                          height: 32,
                          child: Text(unit.label.toString()),
                        ),
                      )
                          .toList(),
                      onChanged: (value) => provider.selectUnit(value),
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
                hintStyle: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: context.colorScheme.onSurfaceVariant,
                ),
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
      padding: EdgeInsets.only(bottom: context.padding.bottom) +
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
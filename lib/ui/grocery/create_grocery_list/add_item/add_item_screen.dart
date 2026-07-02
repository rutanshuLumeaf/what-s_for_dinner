part of 'add_item.dart';

class AddItemScreen extends StatelessWidget {
  static const String routeName = "/add_item";

  static Widget builder(BuildContext context) {
    final args = context.args as AddItemArgs?;
    return ChangeNotifierProvider<AddItemProvider>(
      create: (context) => AddItemProvider(context: context, args: args),
      child: AddItemScreen(),
    );
  }

  const AddItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isEditMode = context.select<AddItemProvider, bool>(
          (value) => value.isEditMode,
    );

    return GradientScaffold(
      appBar: GradientAppBar(),
      body: _Body(),
      bottomNavigationBar: _AddItemsBottomBar(isEditMode: isEditMode),
    );
  }
}


class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AddItemProvider>();
    final isEditMode = context.select<AddItemProvider, bool>(
          (value) => value.isEditMode,
    );
    final units = context.select<AddItemProvider, List<IngredientUnit>>(
          (value) => value.units,
    );
    final selectedUnit = context.select<AddItemProvider, IngredientUnit?>(
          (value) => value.selectedUnit,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Spacing.normal),
      child: Form(
        key: provider.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isEditMode ? "Edit Item" : "Add Item",
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.colorScheme.onSurface,
              ),
            ),
            Gap(Spacing.xSmall),
            Text(
              isEditMode
                  ? "Update the details of your selected item below."
                  : "Add a new item to your inventory",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),
            Gap(Spacing.xxLarge),
            AppInputField(
              hintText: "Enter Item name",
              labelText: "Item Name",
              controller: provider.itemNameController,
              textInputAction: TextInputAction.next,
              hintStyle: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.surfaceTint,
                fontWeight: FontWeight.w400,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Item name is required";
                }
                return null;
              },
            ),
            Gap(Spacing.normal),
            Row(
              children: [
                Expanded(
                  child: AppInputField(
                    controller: provider.quantityController,
                    hintText: "Enter amount",
                    labelText: "Quantity",
                    hintStyle: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.surfaceTint,
                      fontWeight: FontWeight.w400,
                    ),
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Item quantity is required";
                      }
                      return null;
                    },
                  ),
                ),
                Gap(Spacing.normal),
                Expanded(
                  child: AppDropdownField<IngredientUnit>(
                    labelText: "Unit",
                    hintText: "Select a unit",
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
          ],
        ),
      ),
    );
  }
}


class _AddItemsBottomBar extends StatelessWidget {
  final bool isEditMode;

  const _AddItemsBottomBar({required this.isEditMode});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AddItemProvider>();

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
              onTap: () => provider.onSubmit(),
              child: Text(
                isEditMode ? "Save Changes" : "Add Item",
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.secondary,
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
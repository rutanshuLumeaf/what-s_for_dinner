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

              if (isGenerated) ...[Gap(Spacing.normal), _GeneratedView()],
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding:
            const EdgeInsets.all(Spacing.normal) +
            EdgeInsets.only(bottom: context.padding.bottom),
        child: PrimaryButton(
          onTap: () => provider.validateForm(),
          child: Text(
            "Generate Grocery",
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

class _DateDisplay extends StatelessWidget {
  final bool isCompact;

  const _DateDisplay({this.isCompact = false});

  @override
  Widget build(BuildContext context) {
    final tab = context.select<GenerateGroceryListProvider, DateSelectionTab>(
      (value) => value.selectionTab,
    );
    final isSingleInMulti = context.select<GenerateGroceryListProvider, bool>(
      (value) => value.isMultiSingleSelection,
    );

    return switch (tab) {
      DateSelectionTab.singleDate => _SingleDateRow(isCompact: isCompact),
      DateSelectionTab.dateRange => _RangeDateRow(isCompact: isCompact),
      DateSelectionTab.multipleDates =>
        isSingleInMulti
            ? _SingleDateRow(isCompact: isCompact)
            : _MultiDateRow(isCompact: isCompact),
    };
  }
}

class _SingleDateRow extends StatelessWidget {
  final bool isCompact;

  const _SingleDateRow({this.isCompact = false});

  @override
  Widget build(BuildContext context) {
    final tab = context.select<GenerateGroceryListProvider, DateSelectionTab>(
      (value) => value.selectionTab,
    );
    final label = tab == DateSelectionTab.multipleDates
        ? context.select<GenerateGroceryListProvider, String>(
            (value) => value.multiDatePreviewLabel,
          )
        : context.select<GenerateGroceryListProvider, String>(
            (value) => value.singleDateLabel,
          );

    return Row(
      children: [
        Assets.icons.grocery.icCalendar.svg(
          colorFilter: ColorFilter.mode(
            context.colorScheme.primary,
            BlendMode.srcIn,
          ),
          height: 26,
        ),
        Gap(Spacing.small),
        Text(
          label,
          style:
              (isCompact
                      ? context.textTheme.bodyMedium
                      : context.textTheme.bodyLarge)
                  ?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
        ),
      ],
    );
  }
}

class _RangeDateRow extends StatelessWidget {
  final bool isCompact;

  const _RangeDateRow({this.isCompact = false});

  @override
  Widget build(BuildContext context) {
    final label = context.select<GenerateGroceryListProvider, String>(
      (value) => value.rangeDateLabel,
    );

    return Row(
      children: [
        Assets.icons.grocery.icCalendar.svg(
          colorFilter: ColorFilter.mode(
            context.colorScheme.primary,
            BlendMode.srcIn,
          ),
          height: 26,
        ),
        Gap(Spacing.small),
        Text(
          label,
          style:
              (isCompact
                      ? context.textTheme.bodyMedium
                      : context.textTheme.bodyLarge)
                  ?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
        ),
      ],
    );
  }
}

class _MultiDateRow extends StatelessWidget {
  final bool isCompact;

  const _MultiDateRow({this.isCompact = false});

  @override
  Widget build(BuildContext context) {
    final label = context.select<GenerateGroceryListProvider, String>(
      (value) => value.multiDatePreviewLabel,
    );

    if (label.isEmpty) return const SizedBox.shrink();

    return CommonButton.cupertino(
      onTap: () =>
          context.read<GenerateGroceryListProvider>().openSelectedDatesSheet(),
      child: Row(
        children: [
          Assets.icons.grocery.icCalendar.svg(
            colorFilter: ColorFilter.mode(
              context.colorScheme.primary,
              BlendMode.srcIn,
            ),
            height: 26,
          ),
          Gap(Spacing.small),
          Expanded(
            child: Text(
              label,
              style:
                  (isCompact
                          ? context.textTheme.bodyMedium
                          : context.textTheme.bodyLarge)
                      ?.copyWith(
                        color: context.colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Gap(Spacing.small),
          Text(
            "See all",
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: context.colorScheme.primary,
          ),
        ],
      ),
    );
  }
}

class _GeneratedView extends StatelessWidget {
  const _GeneratedView();

  @override
  Widget build(BuildContext context) {
    final groceryName = context.select<GenerateGroceryListProvider, String>(
      (value) => value.groceryListName,
    );
    final servingSize = context.select<GenerateGroceryListProvider, String>(
      (value) => value.servingSize,
    );

    final radius = ShapeBorderRadius.large;

    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: Spacing.normal,
            vertical: Spacing.large,
          ),
          decoration: BoxDecoration(
            color: context.colorScheme.surface,
            borderRadius: radius,
            border: GradientBorderContainer(
              width: 2,
              borderRadius: radius,
              gradient: AppGradients.ingredientActiveBorderGradient,
            ),
          ),
          child: Column(
            children: [
              const _DateDisplay(isCompact: true),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: Spacing.medium),
                child: Divider(),
              ),

              Row(
                children: [
                  Assets.icons.grocery.icItem.svg(
                    colorFilter: ColorFilter.mode(
                      context.colorScheme.primary,
                      BlendMode.srcIn,
                    ),
                    height: 26,
                  ),
                  Gap(Spacing.small),
                  Text(
                    groceryName,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: Spacing.medium),
                child: Divider(),
              ),

              Row(
                children: [
                  Assets.icons.grocery.icPeople.svg(
                    colorFilter: ColorFilter.mode(
                      context.colorScheme.primary,
                      BlendMode.srcIn,
                    ),
                    height: 26,
                  ),
                  Gap(Spacing.small),
                  Text(
                    "$servingSize People",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        Gap(Spacing.large),

        Container(
          padding: EdgeInsets.symmetric(
            vertical: Spacing.large,
            horizontal: Spacing.normal,
          ),
          decoration: BoxDecoration(
            borderRadius: ShapeBorderRadius.large,
            border: Border.all(color: context.colorScheme.outline),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Assets.icons.grocery.icTotalItems.svg(),
                  Gap(Spacing.xSmall),
                  Text(
                    "5 Items",
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(),
                  CommonButton.cupertino(
                    onTap: () {
                      context.navigator.pushNamed(AddItemScreen.routeName);
                    },
                    child: Container(
                      height: 32,
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(horizontal: Spacing.small),
                      decoration: BoxDecoration(
                        color: context.colorScheme.secondary,
                        borderRadius: ShapeBorderRadius.xLarge,
                        border: Border.all(color: context.colorScheme.primary),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.add, color: context.colorScheme.primary),
                          Text(
                            "Add Items",
                            style: context.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w400,
                              color: context.colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Gap(Spacing.xLarge),
              Row(
                children: [
                  Text(
                    "Onion",
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "1kg",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Gap(Spacing.medium),
                  Assets.icons.grocery.icEdit.svg(),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: Spacing.medium),
                child: Divider(),
              ), Row(
                children: [
                  Text(
                    "Paneer",
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "400g",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Gap(Spacing.medium),
                  Assets.icons.grocery.icEdit.svg(),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: Spacing.medium),
                child: Divider(),
              ), Row(
                children: [
                  Text(
                    "Onion",
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "700g",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Gap(Spacing.medium),
                  Assets.icons.grocery.icEdit.svg(),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

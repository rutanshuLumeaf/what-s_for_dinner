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
            _GroceryDetail(),
            Gap(Spacing.normal),
            _ItemDetails(),
            Gap(Spacing.large)
          ],
        ),
      ),
    );
  }
}


class _ItemDetails extends StatelessWidget {
  const _ItemDetails();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<GroceryListDetailProvider>();
    final items = context.select<GroceryListDetailProvider, List<GroceryItem>>(
          (value) => value.items,
    );
    final doneCount = context.select<GroceryListDetailProvider, int>(
          (value) => value.doneCount,
    );
    final totalItems = context.select<GroceryListDetailProvider, int>(
          (value) => value.totalItems,
    );
    final isAllSelected = context.select<GroceryListDetailProvider, bool>(
          (value) => value.isAllSelected,
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Spacing.normal,
        vertical: Spacing.large,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: context.colorScheme.outline),
        borderRadius: ShapeBorderRadius.large,
        color: Colors.transparent,
      ),
      child: Column(
        children: [
          CommonButton.cupertino(
            onTap: () => provider.toggleSelectAll(!isAllSelected),
            child: Row(
              children: [
                SizedBox(
                  height: 15,
                  width: 15,
                  child: Checkbox(
                    value: isAllSelected,
                    onChanged: (value) => provider.toggleSelectAll(value ?? false),
                  ),
                ),
             Gap(Spacing.medium),
                Text(
                  "Select All",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Text(
                  "$doneCount / $totalItems Done",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          ...List.generate(items.length, (index) {
            final item = items[index];
            return Column(
              children: [
                Gap(Spacing.medium),
                const Divider(height: 0),
                Gap(Spacing.medium),
                CommonButton.cupertino(
                  onTap: () => provider.toggleItem(index),
                  child: Row(
                    children: [
                      SizedBox(
                        height: 15,
                        width: 15,
                        child: Checkbox(
                          value: item.isDone,
                          onChanged: (value) => provider.toggleItem(index),
                        ),
                      ),
                      Gap(Spacing.medium),
                      Text(
                        item.name,
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                          decoration: item.isDone
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          decorationColor: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        item.quantity,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}


class _GroceryDetail extends StatelessWidget {
  const _GroceryDetail();

  @override
  Widget build(BuildContext context) {
    final totalItems = context.select<GroceryListDetailProvider, int>(
          (value) => value.totalItems,
    );

    return Container(
      width: context.width,
      padding: EdgeInsets.symmetric(
        vertical: Spacing.large,
        horizontal: Spacing.normal,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: ShapeBorderRadius.large,
      ),
      child: Column(
        children: [
          _GroceryDetailItems(
            icon: Assets.icons.dashboard.icCalendar.svg(
              colorFilter: ColorFilter.mode(
                context.colorScheme.primary,
                BlendMode.srcIn,
              ),
            ),
            label: "From 10 Feb To 18 Feb",
          ),
          Gap(Spacing.medium),
          Divider(
            color: context.colorScheme.surfaceContainerLow,
            height: 0,
          ),
          Gap(Spacing.medium),
          _GroceryDetailItems(
            icon: Assets.icons.dashboard.icGrocery.svg(
              colorFilter: ColorFilter.mode(
                context.colorScheme.primary,
                BlendMode.srcIn,
              ),
            ),
            label: "Grocery Name",
          ),
          Gap(Spacing.medium),
          Divider(
            color: context.colorScheme.surfaceContainerLow,
            height: 0,
          ),
          Gap(Spacing.medium),
          _GroceryDetailItems(
            icon: Assets.icons.grocery.icPeople.svg(
              colorFilter: ColorFilter.mode(
                context.colorScheme.primary,
                BlendMode.srcIn,
              ),
            ),
            label: "4 People",
          ),
          Gap(Spacing.medium),
          Divider(
            color: context.colorScheme.surfaceContainerLow,
            height: 0,
          ),
          Gap(Spacing.medium),
          _GroceryDetailItems(
            icon: Assets.icons.grocery.icTotalItems.svg(
              colorFilter: ColorFilter.mode(
                context.colorScheme.primary,
                BlendMode.srcIn,
              ),
            ),
            label: "$totalItems Total Items",
          ),
        ],
      ),
    );
  }
}


class _GroceryDetailItems extends StatelessWidget {
  final Widget icon;
  final String label;

  const _GroceryDetailItems({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        icon,
        Gap(Spacing.small),
        Text(
          label,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
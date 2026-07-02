part of '../generate_grocery_list.dart';


class GeneratedView extends StatelessWidget {
  const GeneratedView();

  @override
  Widget build(BuildContext context) {
    final items = context.select<GenerateGroceryListProvider, List<GroceryItem>>(
          (value) => value.items,
    );
    final showItemsError = context.select<GenerateGroceryListProvider, bool>(
          (value) => value.showItemsError,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GroceryCard(),
        Gap(Spacing.large),
        Container(
          padding: EdgeInsets.symmetric(
            vertical: Spacing.large,
            horizontal: Spacing.normal,
          ),
          decoration: BoxDecoration(
            borderRadius: ShapeBorderRadius.large,
            border: Border.all(
              color: showItemsError
                  ? context.colorScheme.error
                  : context.colorScheme.outline,
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Assets.icons.grocery.icTotalItems.svg(),
                  Gap(Spacing.xSmall),
                  Text(
                    "${items.length} ${items.length == 1 ? 'Item' : 'Items'}",
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(),
                  CommonButton.cupertino(
                    onTap: () =>
                        context.read<GenerateGroceryListProvider>().openAddItemScreen(),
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
              if (items.isEmpty) ...[
                Gap(Spacing.xLarge),
                _EmptyView(),
              ] else ...[
                Gap(Spacing.xLarge),
                ...items.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  return Column(
                    children: [
                      _GroceryItemRow(item: item),
                      if (index < items.length - 1)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: Spacing.medium),
                          child: Divider(),
                        ),
                    ],
                  );
                }),
              ],
            ],
          ),
        ),

        if (showItemsError) ...[
          Gap(Spacing.xSmall),
          Padding(
            padding: const EdgeInsets.only(left: Spacing.xSmall),
            child: Text(
              "Please add at least one item to save the list",
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.error,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ],
    );
  }
}


class _GroceryItemRow extends StatelessWidget {
  final GroceryItem item;

  const _GroceryItemRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: () =>
          context.read<GenerateGroceryListProvider>().openEditItemScreen(item),
      child: Row(
        children: [
          Expanded(
            child: Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              item.name,
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              maxLines: 1,

              overflow: TextOverflow.ellipsis,
              "${item.quantity} ${item.unit.label}",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Gap(Spacing.medium),
          Assets.icons.grocery.icEdit.svg(),
        ],
      ),
    );
  }
}

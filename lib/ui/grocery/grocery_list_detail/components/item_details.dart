part of '../grocery_list_detail.dart';

class ItemDetails extends StatelessWidget {
  const ItemDetails({super.key});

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


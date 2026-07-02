part of '../generate_grocery_list.dart';


class GroceryCard extends StatelessWidget {
  const GroceryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final groceryName = context.select<GenerateGroceryListProvider, String>(
          (value) => value.groceryListName,
    );
    final servingSize = context.select<GenerateGroceryListProvider, String>(
          (value) => value.servingSize,
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Spacing.normal,
        vertical: Spacing.large,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: ShapeBorderRadius.large,
        border: GradientBorderContainer(
          width: 2,
          borderRadius: ShapeBorderRadius.large,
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
              Expanded(
                child: Text(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  groceryName,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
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
              Expanded(
                child: Text(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  "$servingSize People",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
part of '../grocery_list_detail.dart';


class GroceryDetail extends StatelessWidget {
  const GroceryDetail({super.key});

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
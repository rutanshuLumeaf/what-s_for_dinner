part of 'grocery.dart';

class GroceryCell extends StatelessWidget {
  final GroceryModel grocery;

  const GroceryCell({super.key, required this.grocery});

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: () {
        context.navigator.pushNamed(GroceryListDetailScreen.routeName);
      },
      child: Container(
        width: context.width,
        padding: EdgeInsets.all(Spacing.normal),
        decoration: BoxDecoration(
          borderRadius: ShapeBorderRadius.normal,
          color: context.colorScheme.surfaceContainer,
          image: DecorationImage(
            image: AssetImage(Assets.images.grocery.groceryBg.path),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: context.colorScheme.shadow.withColorOpacity(0.08),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  grocery.name,
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Gap(Spacing.medium),

                _InfoRow(
                  icon: Assets.icons.grocery.icCalendar.svg(),
                  text: grocery.date,
                ),
                Gap(Spacing.small),

                _InfoRow(
                  icon: Assets.icons.grocery.icPeople.svg(),
                  text: "${grocery.people} People",
                ),
                Gap(Spacing.small),

                _InfoRow(
                  icon: Assets.icons.grocery.icItem.svg(),
                  text: "${grocery.totalItems} Items",
                ),

              ],
            ),

            Positioned(
              top: 0,
              right: 0,
              child: PopupMenuButton<String>(
                color: Colors.transparent,
                elevation: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Spacing.normal,
                    vertical: Spacing.small,
                  ),
                  decoration: BoxDecoration(
                    color: context.colorScheme.secondaryContainer,
                    borderRadius: ShapeBorderRadius.medium,
                  ),
                  child: Assets.icons.home.icRecipeCellOptions.svg(),
                ),
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    enabled: false,
                    padding: EdgeInsets.zero,
                    child: IntrinsicWidth(
                      child: PopUpOptionsMenu(options: _GroceryOptionsMenu()),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 0,
              right: 0,
              child: Text(
                "${grocery.completed} / ${grocery.totalItems} Done",
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class _InfoRow extends StatelessWidget {
  final Widget icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        icon,
        Gap(Spacing.xSmall),
        Text(
          text,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
part of '../calendar.dart';


class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    final selectedDateLabel = context.select<CalendarProvider, String>(
          (value) => value.selectedDateLabel,
    );
    final provider = context.read<CalendarProvider>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Spacing.xxxLarge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "No meal plan $selectedDateLabel",
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: context.colorScheme.onSurface,
            ),
          ),
          const Gap(Spacing.xSmall),
          Text(
            textAlign: TextAlign.center,
            "You haven't added any meals for this date Choose a recipe or create a new one.",
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w400,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const Gap(Spacing.small),
          SizedBox(
            height: 33,
            child: FilledButton(
              onPressed: () => provider.showAddMealBottomSheet(),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: Spacing.large,
                ),
                backgroundColor: context.colorScheme.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: ShapeBorderRadius.xLarge,
                ),
              ),
              child: Row(
                spacing: Spacing.xSmall,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add, color: context.colorScheme.onPrimary, size: 18),
                  Text(
                    "Add meal for this date",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

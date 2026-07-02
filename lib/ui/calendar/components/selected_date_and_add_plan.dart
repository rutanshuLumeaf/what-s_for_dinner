part of '../calendar.dart';

class _SelectedDateAndAddPlan extends StatelessWidget {
  const _SelectedDateAndAddPlan();

  @override
  Widget build(BuildContext context) {

    final recipes = context.select<CalendarProvider, List<RecipeModel>>(
          (value) => value.recipes,
    );

    final selectedDateLabel = context.select<CalendarProvider, String>(
          (value) => value.selectedDateLabel,
    );

    final provider = context.read<CalendarProvider>();

    return         Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.normal,
        vertical: Spacing.small,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            selectedDateLabel,
            style: context.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: context.colorScheme.onSurface,
            ),
          ),
          if(recipes.isNotEmpty)
            ...[
              SizedBox(
                height: 32,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 10,vertical: 6)
                  ),
                  onPressed: () {
                    provider.showAddMealBottomSheet();
                  },
                  child: Row(
                    spacing: Spacing.xSmall,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.add, color: Colors.white, size: 18),
                      Text(
                        "Add Meal Plan",
                        style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.onPrimary,
                            fontWeight: FontWeight.w500
                        ),
                      ),
                    ],
                  ),
                ),
              ),]
        ],
      ),
    );
  }
}

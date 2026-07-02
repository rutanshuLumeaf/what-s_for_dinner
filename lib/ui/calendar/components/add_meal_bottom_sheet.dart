part of '../calendar.dart';

class _AddMealBottomSheet extends StatelessWidget {
  final List<RecipeModel> recipes;

  const _AddMealBottomSheet({
    required this.recipes,
  });

  static Future<T?> show<T>(
      BuildContext context, {
        required List<RecipeModel> recipes,
      }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _AddMealBottomSheet(recipes: recipes),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width,
      height: context.height * 0.7,
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: const BorderRadius.vertical(top: RadiusValues.xLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Gap(Spacing.xSmall),
          Center(
            child: Container(
              width: 60,
              height: 4,
              decoration: BoxDecoration(
                color: context.colorScheme.surfaceContainerLow,
                borderRadius: ShapeBorderRadius.small,
              ),
            ),
          ),

          const Gap(Spacing.medium),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Spacing.normal),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Choose a Meal Plan",
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: context.colorScheme.onSurface,
                        ),
                      ),
                      const Gap(Spacing.xSmall),
                      Text(
                        "Select a meal from below to schedule for 26 February",
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                CommonButton.cupertino(
                  onTap: () {
                    context.navigator.pop();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(Spacing.small),
                    decoration: BoxDecoration(
                      color: context.colorScheme.surfaceContainer,
                      border: Border.all(
                        color: context.colorScheme.surfaceContainerLow,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Assets.icons.calendar.icClose.svg(),
                  ),
                ),
              ],
            ),
          ),


          Expanded(
            child: recipes.isEmpty ?
              const Center(
                child: Text("No meal plan found"),
              ) : ListView.separated(
              padding: const EdgeInsets.all(
                Spacing.normal
              ),
              itemCount: recipes.length,
              separatorBuilder: (context, index) => const Gap(Spacing.medium),
              itemBuilder: (context, index) {
                return RecipeCell(
                  isMealPlan: true,
                  recipeModel: recipes[index],
                );
              },
            ),
          ),

          const Gap(Spacing.large),
        ],
      ),
    );
  }
}
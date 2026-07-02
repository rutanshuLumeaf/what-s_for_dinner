part of '../home.dart';


class _TodayRecipe extends StatelessWidget {
  const _TodayRecipe();

  @override
  Widget build(BuildContext context) {
    final recipes = context.select<HomeProvider, List<RecipeModel>>(
          (value) => value.recipes,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Spacing.normal),
          child: Text(
            "Today Recipe",
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Gap(Spacing.medium),
        Builder(
          builder: (context) {
            if(recipes.isEmpty){
              return SizedBox(
                height: context.height * 0.35,
                child: const Center(
                  child: RecipeEmptyView(),
                ),
              );
            }
            return ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: Spacing.normal,
              ),
              itemCount: recipes.length,
              separatorBuilder: (context, index) => Gap(Spacing.medium),
              itemBuilder: (context, index) {
                return RecipeCell(recipeModel: recipes[index]);
              },
            );
          }
        ),
        SizedBox(height: 100),
      ],
    );
  }
}

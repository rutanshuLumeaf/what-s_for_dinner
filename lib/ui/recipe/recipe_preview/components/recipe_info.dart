part of '../recipe_preview.dart';


class _RecipeInfo extends StatelessWidget {
  const _RecipeInfo();

  @override
  Widget build(BuildContext context) {
    final ingredients = context.select<RecipePreviewProvider, List<IngredientItem>>(
          (value) => value.ingredients,
    );

    return Container(
      margin: EdgeInsets.symmetric(vertical: Spacing.normal),
      width: context.width,
      padding: EdgeInsets.symmetric(
        horizontal: Spacing.normal,
        vertical: Spacing.large,
      ),
      decoration: BoxDecoration(
        borderRadius: ShapeBorderRadius.normal,
        border: Border.all(color: context.colorScheme.surfaceContainerLow),
        color: context.colorScheme.surfaceContainer,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Avocado Toast with Eggs",
            style: context.textTheme.titleLarge?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),

          Gap(Spacing.medium),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: Spacing.medium,
              vertical: Spacing.xSmall,
            ),
            decoration: BoxDecoration(
              color: context.colorScheme.secondary,
              borderRadius: ShapeBorderRadius.xLarge,
            ),
            child: Text(
              "Breakfast",
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          Gap(Spacing.medium),


          _RecipeInfoItems(icon: Assets.icons.recipe.icKcal.path, label: "320 kcal"),

          Gap(Spacing.medium),
          _RecipeInfoItems(icon: Assets.icons.recipe.icPeople.path, label: "4 People"),
          Gap(Spacing.medium),

          Text(
            "# Keywords:",
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),

          Gap(Spacing.small),

          _RecipeKeywordsView(),

          Gap(Spacing.normal),

          Text(
            "Ingredients:",
            style: context.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: context.colorScheme.onSurface,
            ),
          ),

          Gap(Spacing.small),

          ...ingredients.map(
                (ingredient) => Padding(
              padding: EdgeInsets.only(bottom: Spacing.xSmall),
              child: _IngredientsContainer(
                name: ingredient.name,
                quantity: ingredient.quantity,
              ),
            ),
          ),
        ],
      ),
    );
  }
}



class _IngredientsContainer extends StatelessWidget {
  final String name;
  final String quantity;

  const _IngredientsContainer({
    required this.name,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: Spacing.medium,
        horizontal: Spacing.normal,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.secondaryContainer,
        borderRadius: ShapeBorderRadius.medium,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            quantity,
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}


class _RecipeInfoItems extends StatelessWidget {
  final String icon;
  final String label;
  const _RecipeInfoItems({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(icon,height: 22,),
        Gap(Spacing.xSmall),
        Text(
          label,
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}



class _RecipeKeywordsView extends StatelessWidget {
  const _RecipeKeywordsView();

  @override
  Widget build(BuildContext context) {
    final keywordRows = context
        .select<RecipePreviewProvider, List<String>>(
          (value) => value.keywords,
    );

    return GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,mainAxisExtent: 28),
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: keywordRows.length,
        itemBuilder: (context, index) {
          return _KeywordItem(text: keywordRows[index]);
        },);

  }
}


class _KeywordItem extends StatelessWidget {
  final String text;

  const _KeywordItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: Spacing.small,
      children: [
        CircleAvatar(radius: 2.5,backgroundColor: context.colorScheme.onSurfaceVariant,),
        Text(
          text,
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
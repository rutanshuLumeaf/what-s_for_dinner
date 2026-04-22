part of 'recipe_preview.dart';

class RecipePreviewScreen extends StatelessWidget {
  static const String routeName = "/recipe_preview";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<RecipePreviewProvider>(
      create: (context) => RecipePreviewProvider(context: context),
      child: RecipePreviewScreen(),
    );
  }

  const RecipePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: GradientAppBar(title: "Recipe Preview"),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: Spacing.normal,
          vertical: Spacing.medium,
        ),
        child: Column(children: [_RecipeImage(), _RecipeInfo()]),
      ),
    );
  }
}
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
              horizontal: Spacing.small,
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

          Row(
            children: [
              Assets.icons.recipe.icKcal.svg(),
              Gap(Spacing.xSmall),
              Text(
                "320 kcal",
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          Gap(Spacing.medium),

          Row(
            children: [
              Assets.icons.recipe.icPeople.svg(),
              Gap(Spacing.xSmall),
              Text(
                "4 People",
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          Gap(Spacing.medium),

          Text(
            "# Keywords:",
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),

          Gap(Spacing.small),

          RecipeKeywordsView(),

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

class RecipeKeywordsView extends StatelessWidget {
  const RecipeKeywordsView({super.key});

  @override
  Widget build(BuildContext context) {
    final keywordRows = context
        .select<RecipePreviewProvider, List<List<String>>>(
          (value) => value.keywordRows,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: keywordRows.map((row) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: Spacing.small),
          child: Row(
            children: [
              Expanded(child: _KeywordItem(text: row[0])),

              Expanded(
                child: row.length > 1
                    ? _KeywordItem(text: row[1])
                    : const SizedBox(),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _KeywordItem extends StatelessWidget {
  final String text;

  const _KeywordItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "•",
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        const Gap(Spacing.small),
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

class _RecipeImage extends StatelessWidget {
  const _RecipeImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.shadow.withColorOpacity(0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        borderRadius: ShapeBorderRadius.normal,
        border: Border.all(color: context.colorScheme.surfaceContainer),
      ),
      child: NetworkImageBuilder(
        height: 200,
        width: context.width,
        imageUrl:
            "https://res.cloudinary.com/dzz94crx8/image/upload/v1776849773/What%27s%20for%20dinner/food1.png",
        borderRadius: ShapeBorderRadius.normal,
        boxFit: BoxFit.cover,
      ),
    );
  }
}

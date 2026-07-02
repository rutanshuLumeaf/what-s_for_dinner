part of '../create_recipe.dart';

class _Ingredients extends StatelessWidget {
  const _Ingredients();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CreateRecipeProvider>();

    final ingredients = context.select<CreateRecipeProvider, List<IngredientModel>>(
          (value) => value.ingredients,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Ingredients",
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: context.colorScheme.onSurface,
          ),
        ),
        const Gap(Spacing.small),

        if (ingredients.isEmpty)
          Container(
            padding: const EdgeInsets.all(1),
            decoration: BoxDecoration(
              gradient: AppGradients.ingredientBorderGradient,
              borderRadius: ShapeBorderRadius.normal,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: Spacing.normal,
                vertical: Spacing.medium,
              ),
              decoration: BoxDecoration(
                color: context.colorScheme.surfaceContainer,
                borderRadius: ShapeBorderRadius.normal,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Assets.icons.recipe.icCarrot.svg(),
                      const Gap(Spacing.small),
                      Expanded(
                        child: Text(
                          "Enter Ingredient name",
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.surfaceTint,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: Spacing.small),
                    child: Divider(color: context.colorScheme.surfaceContainerLow),
                  ),
                  const Gap(Spacing.xSmall),
                  Row(
                    children: [
                      Assets.icons.recipe.icQuantity.svg(),
                      const Gap(Spacing.small),
                      Text(
                        "Enter Quantity + Unit",
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.surfaceTint,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: Spacing.small),
                    child: Divider(color: context.colorScheme.surfaceContainerLow),
                  ),
                  const Gap(Spacing.xSmall),
                  Row(
                    children: [
                      Assets.icons.recipe.icNotes.svg(),
                      const Gap(Spacing.small),
                      Text(
                        "Enter Notes",
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.surfaceTint,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

        ...ingredients.asMap().entries.map((entry) {
          final index = entry.key;
          final ingredient = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: Spacing.medium),
            child: _IngredientCard(
              ingredient: ingredient,
              onEdit: () => provider.editIngredient(index),
              onDelete: () => provider.removeIngredient(index),
            ),
          );
        }),

        const Gap(Spacing.normal),

        CommonButton.cupertino(
          onTap: () => provider.addIngredient(),
          child: Container(
            width: context.width,
            height: 36,
            decoration: BoxDecoration(
              color: context.colorScheme.outlineVariant,
              borderRadius: ShapeBorderRadius.xLarge,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Assets.icons.recipe.icAdd.svg(),
                const Gap(Spacing.xSmall),
                Text(
                  "Add Ingredients",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _IngredientCard extends StatelessWidget {
  const _IngredientCard({
    required this.ingredient,
    required this.onEdit,
    required this.onDelete,
  });

  final IngredientModel ingredient;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        gradient: AppGradients.ingredientActiveBorderGradient,
        borderRadius: ShapeBorderRadius.normal,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: Spacing.normal,
          vertical: Spacing.medium,
        ),
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainer,
          borderRadius: ShapeBorderRadius.normal,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Assets.icons.recipe.icCarrot.svg(),
                const Gap(Spacing.small),
                Expanded(
                  child: Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    ingredient.name,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                  color: Colors.transparent,
                  elevation: 0,
                  surfaceTintColor: Colors.transparent,
                  padding: EdgeInsets.zero,
                  menuPadding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  popUpAnimationStyle: AnimationStyle(
                    curve: Curves.easeOut,
                    duration: 200.milliseconds,
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(
                      horizontal: Spacing.normal,
                      vertical: Spacing.small,
                    ),
                    decoration: BoxDecoration(
                      color: context.colorScheme.secondaryContainer,
                      borderRadius: ShapeBorderRadius.medium,
                    ),
                    child: Icon(Icons.more_vert,color: context.colorScheme.onSurfaceVariant,),
                  ),
                  itemBuilder: (context) => [
                    PopupMenuItem<String>(
                      enabled: false,
                      padding: EdgeInsets.zero,
                      child: IntrinsicWidth(
                        child: PopUpOptionsMenu(
                          options: IngredientOptions(
                            onEdit: onEdit,
                            onDelete: onDelete,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Spacing.small),
              child: Divider(color: context.colorScheme.surfaceContainerLow),
            ),
            const Gap(Spacing.xSmall),
            Row(
              children: [
                Assets.icons.recipe.icQuantity.svg(),
                const Gap(Spacing.small),
                Expanded(
                  child: Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    "${ingredient.quantity} ${ingredient.unit.split(' ').first}",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Spacing.small),
              child: Divider(color: context.colorScheme.surfaceContainerLow),
            ),
            const Gap(Spacing.xSmall),
            Row(
              children: [
                Assets.icons.recipe.icNotes.svg(),
                const Gap(Spacing.small),
                Expanded(
                  child: Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    ingredient.notes,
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
      ),
    );
  }
}
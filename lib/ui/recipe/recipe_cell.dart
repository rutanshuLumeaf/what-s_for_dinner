part of 'recipe.dart';

class RecipeCell extends StatelessWidget {
  final Recipe recipe;
  final bool isMealPlan;

  const RecipeCell({
    super.key,
    required this.recipe,
    this.isMealPlan = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: Spacing.small) +
              const EdgeInsets.only(top: Spacing.small, bottom: Spacing.medium),
          decoration: BoxDecoration(
            color: context.colorScheme.surfaceContainer,
            borderRadius: ShapeBorderRadius.normal,
            boxShadow: [
              BoxShadow(
                color: context.colorScheme.shadow.withColorOpacity(0.12),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 80,
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainerLowest,
                  borderRadius: ShapeBorderRadius.small,
                  border: Border.all(
                    color: context.colorScheme.surfaceContainerLow,
                    width: 0.8,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: ShapeBorderRadius.small,
                  child: NetworkImageBuilder(
                    imageUrl: recipe.imageUrl,
                    height: 80,
                    width: 80,
                    boxFit: BoxFit.cover,
                  ),
                ),
              ),

              const Gap(Spacing.medium),

              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recipe.name,
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.colorScheme.onSurface,
                      ),
                    ),

                    const Gap(Spacing.small),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Spacing.small,
                        vertical: Spacing.xSmall,
                      ),
                      decoration: BoxDecoration(
                        color: recipe.category.background(context),
                        borderRadius: ShapeBorderRadius.xLarge,
                      ),
                      child: Text(
                        recipe.category.label,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: recipe.category.textColor(context),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    const Gap(Spacing.small),

                    _RecipeCellItemDetails(
                      icon: Assets.icons.home.icKcal.svg(),
                      details: "${recipe.kcal} kcal",
                    ),
                    const Gap(Spacing.small),
                    _RecipeCellItemDetails(
                      icon: Assets.icons.home.icItemsBlack.svg(),
                      details: "${recipe.items} Items",
                    ),
                    const Gap(Spacing.small),
                    _RecipeCellItemDetails(
                      icon: Assets.icons.home.icPeopleBlack.svg(),
                      details: "${recipe.people} People",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        if (!isMealPlan)
          Positioned(
            top: 12,
            right: 12,
            child: PopupMenuButton<String>(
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
                PopupMenuItem<String>(
                  enabled: false,
                  padding: EdgeInsets.zero,
                  child: IntrinsicWidth(child: RecipeOptionsMenu()),
                ),
              ],
            ),
          ),

        if (isMealPlan)
          Positioned(
            bottom: 12,
            right: 12,
            child: SizedBox(
              height: 33,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  alignment: AlignmentDirectional.center,
                  padding: EdgeInsets.symmetric(horizontal:  Spacing.medium)
                ),
                  onPressed: () {}, child: Text(
                  "Add Meal Plan",
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.colorScheme.onPrimary
                ),
              )),
            ),
          ),
      ],
    );
  }
}



class RecipeOptionsMenu extends StatelessWidget {
  const RecipeOptionsMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: ShapeBorderRadius.medium,
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.shadow.withColorOpacity(0.12),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: IntrinsicWidth(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _MenuItem(
              title: "Recipe Details",
              icon: Assets.icons.home.icEye.svg(),
              onTap: () {  },
            ),
            _MenuItem(
              title: "Edit Recipe",
              icon: Assets.icons.home.icReceipeEdit.svg(),
              onTap: () {  },

            ),
            _MenuItem(
              title: "Export Recipe",
              icon: Assets.icons.home.icExport.svg(),
              onTap: () {  },

            ),
            _MenuItem(
              title: "Share Recipe",
              icon: Assets.icons.home.icShare.svg(),
              onTap: () {  },

            ),
            _MenuItem(
              title: "Delete Recipe",
              icon: Assets.icons.home.icDelete.svg(),
              isDelete: true,
              onTap: () {
                context.navigator.pop();
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  isScrollControlled: true,
                  builder: (context) => SizedBox(
                    width: context.width,
                    child: const _DeleteRecipe(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


class _DeleteRecipe extends StatelessWidget {
  const _DeleteRecipe();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(Spacing.small)+EdgeInsets.only(bottom: context.padding.bottom),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: ShapeBorderRadius.xLarge,
        boxShadow: [BoxShadow(
          color: context.colorScheme.shadow.withColorOpacity(0.12),
          blurRadius: 12,
          offset: const Offset(0, 4),
        )]
      ),
      child:Padding(
        padding: const EdgeInsets.symmetric(horizontal: Spacing.normal)+EdgeInsets.only(top: Spacing.small,bottom: Spacing.normal),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
             height: 4,
             width: 60,
              decoration: BoxDecoration(
                color:context.colorScheme.surfaceContainerLow,
                borderRadius: ShapeBorderRadius.large
              ),
            ),
            Gap(Spacing.xLarge),
            Container(
              padding: EdgeInsets.all(Spacing.large),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.colorScheme.errorContainer
              ),
              child: Assets.icons.home.icDelete.svg(height: 34),
            ),
            Gap(Spacing.normal),
            Text(
                "Remove Recipe",
              style: context.textTheme.headlineSmall?.copyWith(
                color: context.colorScheme.onSurface,
                fontWeight: FontWeight.w700
              ),
            ),
            Gap(Spacing.small),
            Text(
              textAlign: TextAlign.center,
                "Are you sure you want to delete this recipe?",
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500
              ),
            ),
            Gap(Spacing.xLarge),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: FilledButton(
                        onPressed: () {
                          context.navigator.pop();
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: context.colorScheme.surfaceContainerLow,
                        ),
                        child: Text(
                            "Cancel",
                            style: context.textTheme.bodyLarge?.copyWith(
                              color: context.colorScheme.surfaceTint,
                              fontWeight: FontWeight.w400
                            )
                        )
                    ),
                  ),
                ),
                Gap(Spacing.normal),
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: context.colorScheme.onErrorContainer,
                      ),
                        onPressed: () {
                        context.navigator.pop();
                        },
                        child: Text(
                            "Yes, Delete",
                            style: context.textTheme.bodyLarge?.copyWith(
                              color: context.colorScheme.errorContainer,
                              fontWeight: FontWeight.w600
                            )
                        )
                    ),
                  ),
                )
              ]
            )
          ],
        ),
      ),
    );
  }
}



class _MenuItem extends StatelessWidget {
  final Widget icon;
  final String title;
  final bool isDelete;
  final VoidCallback onTap;

  const _MenuItem({
    required this.title,
    required this.icon,
    this.isDelete = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CommonButton.material(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Spacing.small) +
            const EdgeInsets.only(left: Spacing.medium, right: Spacing.normal),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              icon,
              const Gap(Spacing.xSmall),
              Text(
                title,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: isDelete
                      ? context.colorScheme.onErrorContainer
                      : context.colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class _RecipeCellItemDetails extends StatelessWidget {
  final Widget icon;
  final String details;

  const _RecipeCellItemDetails({required this.icon, required this.details});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(width: 20, height: 20, child: Center(child: icon)),
        const Gap(Spacing.xSmall),
        Expanded(
          child: Text(
            details,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
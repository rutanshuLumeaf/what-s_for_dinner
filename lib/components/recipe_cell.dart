import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:whats_for_dinner/components/components.dart';
import 'package:whats_for_dinner/core/core.dart';
import 'package:whats_for_dinner/generated/assets.gen.dart';
import 'package:whats_for_dinner/model/recipe_model.dart';
import 'package:whats_for_dinner/resources/resources.dart';
import 'package:whats_for_dinner/ui/recipe/recipe_preview/recipe_preview.dart';
import 'package:whats_for_dinner/utils/common_button.dart';
import 'package:whats_for_dinner/utils/enum.dart';
import 'package:whats_for_dinner/utils/network_image_builder.dart';

class RecipeCell extends StatelessWidget {
  final RecipeModel recipeModel;
  final bool isMealPlan;

  const RecipeCell(
      {super.key, required this.recipeModel, this.isMealPlan = false});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CommonButton.cupertino(
          onTap: () {
            context.navigator.pushNamed(RecipePreviewScreen.routeName);
          },
          child: Container(
            padding:
            EdgeInsets.symmetric(horizontal: Spacing.small) +
                const EdgeInsets.only(
                  top: Spacing.small,
                  bottom: Spacing.medium,
                ),
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceContainer,
              borderRadius: ShapeBorderRadius.normal,
              boxShadow: [
                BoxShadow(
                  color: context.colorScheme.shadow.withColorOpacity(.12),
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
                  child: NetworkImageBuilder(
                    imageUrl: recipeModel.imageUrl,
                    borderRadius: ShapeBorderRadius.small,
                    height: 80,
                    width: 80,
                    boxFit: BoxFit.cover,
                  ),
                ),

                const Gap(Spacing.medium),

                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        recipeModel.name,
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: context.colorScheme.onSurface,
                        ),
                      ),

                      const Gap(Spacing.small),
                      ///recipe category container
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Spacing.small,
                          vertical: Spacing.xSmall,
                        ),
                        decoration: BoxDecoration(
                          color: recipeModel.category.background(context),
                          borderRadius: ShapeBorderRadius.xLarge,
                        ),
                        child: Text(
                          recipeModel.category.label,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: recipeModel.category.textColor(context),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      const Gap(Spacing.small),

                      _RecipeCellItemDetails(
                        icon: Assets.icons.home.icKcal.path,
                        details: "${recipeModel.kcal} kcal",
                      ),
                      const Gap(Spacing.small),
                      _RecipeCellItemDetails(
                        icon: Assets.icons.home.icItemsBlack.path,
                        details: "${recipeModel.items} Items",
                      ),
                      const Gap(Spacing.small),
                      _RecipeCellItemDetails(
                        icon: Assets.icons.home.icPeopleBlack.path,
                        details: "${recipeModel.people} People",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        if (!isMealPlan)
          ...[ Positioned(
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
                alignment: Alignment.center,
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  color: context.colorScheme.secondaryContainer,
                  borderRadius: ShapeBorderRadius.medium,
                ),
                child: Icon(Icons.more_vert,color: context.colorScheme.onSurfaceVariant,),
              ),
              itemBuilder: (context) =>
              [
                PopupMenuItem<String>(
                  enabled: false,
                  padding: EdgeInsets.zero,
                  child: IntrinsicWidth(
                    child: PopUpOptionsMenu(
                        options: const _RecipeOptionsMenu()),
                  ),
                ),
              ],
            ),
          ),
          ],
        if (isMealPlan)
          ...[ Positioned(
            bottom: 12,
            right: 12,
            child: SizedBox(
              height: 33,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  alignment: AlignmentDirectional.center,
                  padding: EdgeInsets.symmetric(horizontal: Spacing.medium),
                ),
                onPressed: () {},
                child: Text(
                  "Add Meal Plan",
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: context.colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
          ),
          ],
      ],
    );
  }
}

class _RecipeOptionsMenu extends StatelessWidget {
  const _RecipeOptionsMenu();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PopUpMenuItem(
          title: "Recipe Details",
          icon: Assets.icons.home.icEye.path,
          onTap: () {
            context.navigator.pushNamed(RecipePreviewScreen.routeName);
          },
        ),
        PopUpMenuItem(
          title: "Edit Recipe",
          icon: Assets.icons.home.icReceipeEdit.path,
          onTap: () {},
        ),
        PopUpMenuItem(
          title: "Export Recipe",
          icon: Assets.icons.home.icExport.path,
          onTap: () {},
        ),
        PopUpMenuItem(
          title: "Share Recipe",
          icon: Assets.icons.home.icShare.path,
          onTap: () {},
        ),
        PopUpMenuItem(
          title: "Delete Recipe",
          icon: Assets.icons.home.icDelete.path,
          isDelete: true,
          onTap: () {
            CommonBottomSheet.show(
              context,
              icon: Assets.icons.home.icDelete.svg(height: 34),
              title: "Remove Recipe",
              description: "Are you sure you want to delete this recipe?",
              cancelLabel: "Cancel",
              confirmLabel: "Yes, Delete",
              onConfirm: () {
                context.navigator.pop();
              },
              isDelete: true,
            );
          },
        ),
      ],
    );
  }
}

class _RecipeCellItemDetails extends StatelessWidget {
  final String icon;
  final String details;

  const _RecipeCellItemDetails({required this.icon, required this.details});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(width: 20,
            height: 20,
            child: Center(child: SvgPicture.asset(icon))),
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
